import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/utliz/save_job_mixin.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';
import 'package:job_finder/app/core/widgets/dialogs/success_dialog.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';
import 'package:job_finder/app/data/providers/job_details_provider.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../data/providers/jobs_provider.dart';
import '../views/widgets/apply_job_bottom_sheet.dart';

class JobDetailsController extends GetxController {
  final JobDetailsProvider jobDetailsProvider = Get.find<JobDetailsProvider>();
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  late final String? jobId;
  JobDetailsResponseModel? jobDetailsResponseModel;
  bool getDetailsIsLoading = false;
  bool isLoadingApply = false;
  int currentDetails = 0;
  bool isSaved = false;
  bool _isSaving = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController notesController = TextEditingController();
  final FocusNode notesFocusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    jobId = Get.arguments?[RouteParameters.jobId];
    isSaved = Get.arguments?[RouteParameters.isSaved] ?? false;
    getJobDetails();
  }

  Future<void> getJobDetails() async {
    try {
      getDetailsIsLoading = true;
      update([GetBuilderIDs.jobDetailsView]);
      final result = await jobDetailsProvider.getJobDetails(id: jobId!);
      if (result.data != null) {
        jobDetailsResponseModel = result.data;
        final fromServer = result.data?.job?.isSaved;
        if (fromServer != null) isSaved = fromServer;
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
    } finally {
      getDetailsIsLoading = false;
      update([GetBuilderIDs.jobDetailsView]);
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void setCurrentDetails(int index) {
    currentDetails = index;
    update([GetBuilderIDs.currentDetailsType]);
  }

  void onApplyToJob() {
    Get.bottomSheet(const ApplyJobBottomSheet());
  }

  Future<void> sendApplyForJob() async {
    if (isLoadingApply || jobId == null) return;
    try {
      isLoadingApply = true;
      update();
      final result = await jobDetailsProvider.applyForJob(
        jobId: jobId!,
        notes: notesController.text.trim().isEmpty
            ? null
            : notesController.text,
      );
      if (result.success) {
        Get.dialog(
          SuccessDialog(
            title: LocalKeys.kApplied.tr,
            message: LocalKeys.kApplicationSent.tr,
            imagePath: Assets.images.icons.appliedImage.path,
            callAfter2Seconds: () => Get.back(),
          ),
        );
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      }
    } finally {
      isLoadingApply = false;
      update();
    }
  }

  /// Optimistic save / unsave: the bookmark flips at once and is rolled back
  /// if the request fails. Other screens' lists are kept in sync.
  Future<void> toggleSave() async {
    final id = jobId;
    if (id == null || _isSaving) return;
    _isSaving = true;
    final wasSaved = isSaved;
    _setSaved(id, !wasSaved);
    try {
      final result = wasSaved
          ? await jobsProvider.removeSavedJob(jobId: id)
          : await jobsProvider.saveJob(jobId: id);
      if (!result.success) {
        _setSaved(id, wasSaved);
        showCustomSnackBar(title: result.message, isError: true);
        return;
      }
      showCustomSnackBar(title: result.message, isError: false);
      SavedJobsSync.syncSavedTab(id, !wasSaved);
    } catch (e) {
      log(e.toString());
      _setSaved(id, wasSaved);
      showCustomSnackBar(
        title: e is ApiException ? e.message : LocalKeys.kSomethingWentWrong.tr,
        isError: true,
      );
    } finally {
      _isSaving = false;
    }
  }

  void _setSaved(String id, bool value) {
    isSaved = value;
    update([GetBuilderIDs.jobSaveButton]);
    SavedJobsSync.mirrorToJobLists(id, value);
  }
}

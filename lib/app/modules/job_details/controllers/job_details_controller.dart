import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/close_route.dart';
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
  int _toggleCount = 0;

  /// Set when the details could not be loaded.
  String? errorMessage;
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
    final togglesBefore = _toggleCount;
    try {
      getDetailsIsLoading = true;
      errorMessage = null;
      update([GetBuilderIDs.jobDetailsView]);
      final result = await jobDetailsProvider.getJobDetails(id: jobId!);
      if (result.data != null) {
        jobDetailsResponseModel = result.data;
        // Do not overwrite a save / unsave that is running or happened while
        // the details were loading.
        final fromServer = togglesBefore == _toggleCount
            ? result.data?.job?.isSaved
            : null;
        isSaved = SavedJobsSync.pending[jobId] ?? fromServer ?? isSaved;
      } else {
        errorMessage = ApiException.fromBody({'message': result.message}).message;
      }
    } catch (e) {
      log(e.toString());
      errorMessage = ApiException.messageOf(e);
    } finally {
      getDetailsIsLoading = false;
      update([GetBuilderIDs.jobDetailsView, GetBuilderIDs.jobSaveButton]);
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

  /// Applying is only possible once the job is on screen.
  bool get canApply => jobDetailsResponseModel?.job != null;

  void onApplyToJob() {
    if (!canApply) return;
    Get.bottomSheet(const ApplyJobBottomSheet());
  }

  Future<void> sendApplyForJob() async {
    if (isLoadingApply || jobId == null || !canApply) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    try {
      isLoadingApply = true;
      update([GetBuilderIDs.applyButton]);
      final result = await jobDetailsProvider.applyForJob(
        jobId: jobId!,
        notes: notesController.text.trim(),
      );
      if (result.success) {
        // Close the sheet first, so the application cannot be sent twice.
        if (!isClosed && (Get.isBottomSheetOpen ?? false)) closeRoute();
        Get.dialog(
          SuccessDialog(
            title: LocalKeys.kApplied.tr,
            message: LocalKeys.kApplicationSent.tr,
            imagePath: Assets.images.icons.appliedImage.path,
          ),
        );
      } else {
        showCustomSnackBar(
          title: ApiException.fromBody({'message': result.message}).message,
        );
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    } finally {
      isLoadingApply = false;
      update([GetBuilderIDs.applyButton]);
    }
  }

  /// Optimistic save / unsave: the bookmark flips at once and is rolled back
  /// if the request fails. Other screens' lists are kept in sync.
  Future<void> toggleSave() async {
    final id = jobId;
    if (id == null || SavedJobsSync.pending.containsKey(id)) return;
    final wasSaved = isSaved;
    SavedJobsSync.pending[id] = !wasSaved;
    _toggleCount++;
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
      SavedJobsSync.pending.remove(id);
    }
  }

  void _setSaved(String id, bool value) {
    isSaved = value;
    update([GetBuilderIDs.jobSaveButton]);
    SavedJobsSync.mirrorToJobLists(id, value);
  }
}

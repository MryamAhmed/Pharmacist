import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController notesController = TextEditingController();
  final FocusNode notesFocusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    jobId = Get.arguments?[RouteParameters.jobId];
    getJobDetails();
  }

  Future<void> getJobDetails() async {
    try {
      getDetailsIsLoading = true;
      update([GetBuilderIDs.jobDetailsView]);
      final result = await jobDetailsProvider.getJobDetails(id: jobId!);
      if (result.data != null) {
        jobDetailsResponseModel = result.data;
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

  void saveJob() async {
    if (jobId == null) return;
    try {
      final result = await jobsProvider.saveJob(jobId: jobId!);
      showCustomSnackBar(title: result.message, isError: !result.success);
    } catch (e) {
      log(e.toString());
    }
  }
}

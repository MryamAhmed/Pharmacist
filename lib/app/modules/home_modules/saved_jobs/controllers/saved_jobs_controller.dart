import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';

import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/jobs_list_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../routes/app_pages.dart';

class SavedJobsController extends GetxController {
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  PharmacyJobsList? jobsList;
  bool isLoadingJobs = false;
  @override
  void onInit() {
    super.onInit();
    getSavedJobs();
  }

  void getSavedJobs() async {
    jobsList = null;
    try {
      isLoadingJobs = true;
      update([GetBuilderIDs.savedJobs]);
      final result = await jobsProvider.getSavedJobs();
      if (result.data != null) {
        jobsList = result.data;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingJobs = false;
      update([GetBuilderIDs.savedJobs]);
    }
  }

  void unSaveJob(String jobId) async {
    try {
      final result = await jobsProvider.removeSavedJob(jobId: jobId);
      showCustomSnackBar(title: result.message, isError: !result.success);
      if (result.success) {
        getSavedJobs();
      }
    } catch (e) {
      log(e.toString());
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

  void navigateToJobDetails(String? jobId) {
    Get.toNamed(Routes.JOB_DETAILS, arguments: {RouteParameters.jobId: jobId});
  }
}

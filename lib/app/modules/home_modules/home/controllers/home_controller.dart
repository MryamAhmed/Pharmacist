import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';
import 'package:job_finder/app/data/services/auth_service.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/jobs_list_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../routes/app_pages.dart';
import '../../app_navigation/controllers/app_navigation_controller.dart';

class HomeController extends GetxController {
  final AuthService authService = Get.find<AuthService>();
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  PharmacyJobsList? jobsList;
  bool isLoadingJobs = false;

  @override
  void onInit() {
    super.onInit();
    getJobs();
  }

  void getJobs() async {
    try {
      isLoadingJobs = true;
      update([GetBuilderIDs.recentJobs]);
      final result = await jobsProvider.getJobsList();
      if (result.data != null) {
        jobsList = result.data;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingJobs = false;
      update([GetBuilderIDs.recentJobs]);
    }
  }

  void onTapSave({required bool isSaved, required String jobId}) {
    if (isSaved) {
      unSaveJob(jobId);
    } else {
      saveJob(jobId);
    }
  }

  void saveJob(String jobId) async {
    try {
      final result = await jobsProvider.saveJob(jobId: jobId);
      showCustomSnackBar(title: result.message, isError: !result.success);
      if (result.success) {
        getJobs();
      }
    } catch (e) {
      log(e.toString());
    }
  }

  void unSaveJob(String jobId) async {
    try {
      final result = await jobsProvider.removeSavedJob(jobId: jobId);
      showCustomSnackBar(title: result.message, isError: !result.success);
      if (result.success) {
        getJobs();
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
    if (jobId == null) return;
    Get.toNamed(Routes.JOB_DETAILS, arguments: {RouteParameters.jobId: jobId});
  }

  void navigateToNotifications() {
    Get.toNamed(Routes.NOTIFICATIONS);
  }

  void navigateToEditProfile() {
    Get.find<AppNavigationController>().onTabSelected(4);
  }
}

import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/save_job_mixin.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';
import 'package:job_finder/app/data/services/auth_service.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/jobs_list_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../routes/app_pages.dart';
import '../../app_navigation/controllers/app_navigation_controller.dart';

class HomeController extends GetxController with SaveJobMixin {
  final AuthService authService = Get.find<AuthService>();
  @override
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  PharmacyJobsList? jobsList;
  bool isLoadingJobs = false;

  @override
  void onInit() {
    super.onInit();
    getJobs();
    // Keep the profile-completion card current (silent, no loader).
    authService.getProfileData();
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

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void navigateToJobDetails(String? jobId, {bool isSaved = false}) {
    if (jobId == null) return;
    Get.toNamed(Routes.JOB_DETAILS, arguments: {
        RouteParameters.jobId: jobId,
        RouteParameters.isSaved: isSaved,
      });
  }

  void navigateToNotifications() {
    Get.toNamed(Routes.NOTIFICATIONS);
  }

  void navigateToAllJobs() {
    Get.find<AppNavigationController>().onTabSelected(2);
  }

  void navigateToEditProfile() {
    Get.find<AppNavigationController>().onTabSelected(3);
  }
}

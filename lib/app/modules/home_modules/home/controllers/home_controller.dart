import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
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

  /// True when the last request failed, so a failure never looks like
  /// "no jobs".
  bool loadFailed = false;

  @override
  void onInit() {
    super.onInit();
    getJobs();
    // Keep the profile-completion card current (silent, no loader).
    authService.getProfileData();
  }

  /// [silent] refreshes in place, without showing the loader.
  Future<void> getJobs({bool silent = false}) async {
    try {
      if (!silent) {
        isLoadingJobs = true;
        update([GetBuilderIDs.recentJobs]);
      }
      final result = await jobsProvider.getJobsList();
      loadFailed = result.data == null && !result.success;
      if (!loadFailed) {
        jobsList = result.data;
        SavedJobsSync.applyPending(jobsList);
      }
    } catch (e) {
      log(e.toString());
      loadFailed = true;
      // The list stays visible, so say that it was not refreshed.
      if (silent && (jobsList?.data?.isNotEmpty ?? false)) {
        showCustomSnackBar(title: ApiException.messageOf(e));
      }
    } finally {
      isLoadingJobs = false;
      update([GetBuilderIDs.recentJobs]);
    }
  }

  /// Pull-to-refresh.
  Future<void> refreshData() async {
    await Future.wait([getJobs(silent: true), authService.getProfileData()]);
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

import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';

import '../../../../core/exceptions/api_exception.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/save_job_mixin.dart';
import '../../../../core/values/localization/local_keys.dart';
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

  /// [silent] refreshes in place, without clearing the list or showing the loader.
  Future<void> getSavedJobs({bool silent = false}) async {
    try {
      if (!silent) {
        jobsList = null;
        isLoadingJobs = true;
        update([GetBuilderIDs.savedJobs]);
      }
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

  /// Optimistic unsave: the card disappears right away and is put back if the
  /// request fails.
  Future<void> unSaveJob(PharmacyJobModel job) async {
    final id = job.id;
    final list = jobsList?.data;
    if (id == null || list == null) return;
    final index = list.indexOf(job);
    if (index < 0) return;

    list.removeAt(index);
    update([GetBuilderIDs.savedJobs]);
    try {
      final result = await jobsProvider.removeSavedJob(jobId: id);
      if (result.success) {
        showCustomSnackBar(title: result.message, isError: false);
        job.isSaved = false;
        SavedJobsSync.mirrorToJobLists(id, false);
        return;
      }
      showCustomSnackBar(title: result.message, isError: true);
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(
        title: e is ApiException ? e.message : LocalKeys.kSomethingWentWrong.tr,
        isError: true,
      );
    }
    // Failed: restore the card where it was.
    list.insert(index.clamp(0, list.length), job);
    update([GetBuilderIDs.savedJobs]);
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
    Get.toNamed(Routes.JOB_DETAILS, arguments: {
        RouteParameters.jobId: jobId,
        RouteParameters.isSaved: isSaved,
      });
  }
}

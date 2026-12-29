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

  /// True when the last request failed, so a failure never looks like
  /// "no savings".
  bool loadFailed = false;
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
      loadFailed = result.data == null && !result.success;
      if (!loadFailed) {
        jobsList = result.data;
        // A job being unsaved right now is already gone from the screen.
        jobsList?.data?.removeWhere((j) => SavedJobsSync.pending[j.id] == false);
      }
    } catch (e) {
      log(e.toString());
      loadFailed = true;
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
    if (SavedJobsSync.pending.containsKey(id)) return;
    final index = list.indexOf(job);
    if (index < 0) return;

    SavedJobsSync.pending[id] = false;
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
    } finally {
      SavedJobsSync.pending.remove(id);
    }
    // Failed: restore the card where it was (the list may have been reloaded).
    final current = jobsList?.data;
    if (current != null && !current.any((j) => j.id == id)) {
      current.insert(index.clamp(0, current.length), job);
    }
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

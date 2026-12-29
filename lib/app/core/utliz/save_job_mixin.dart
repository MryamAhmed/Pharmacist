import 'package:get/get.dart';

import '../../data/models/jobs_list_model.dart';
import '../../data/providers/jobs_provider.dart';
import '../../modules/home_modules/home/controllers/home_controller.dart';
import '../../modules/home_modules/job_search/controllers/job_search_controller.dart';
import '../../modules/home_modules/saved_jobs/controllers/saved_jobs_controller.dart';
import '../exceptions/api_exception.dart';
import '../values/localization/get_builder_ids.dart';
import '../values/localization/local_keys.dart';
import 'custom_snackbar.dart';

/// Keeps the Home, Search and Saved lists consistent after a save / unsave,
/// without refetching anything.
class SavedJobsSync {
  SavedJobsSync._();

  /// Save / unsave requests still running: job id -> the requested state.
  /// Until one finishes, a value fetched from the server must not replace it.
  static final Map<String, bool> pending = {};

  /// Re-applies the running toggles to a freshly fetched list.
  static void applyPending(PharmacyJobsList? list) {
    for (final j in list?.data ?? <PharmacyJobModel>[]) {
      final saved = pending[j.id];
      if (saved != null) j.isSaved = saved;
    }
  }

  /// Copies the new saved state to the Home and Search lists.
  static void mirrorToJobLists(String id, bool saved) {
    void mirror(PharmacyJobsList? list) {
      for (final j in list?.data ?? <PharmacyJobModel>[]) {
        if (j.id == id) j.isSaved = saved;
      }
    }

    if (Get.isRegistered<HomeController>()) {
      final c = Get.find<HomeController>();
      mirror(c.jobsList);
      c.update([GetBuilderIDs.recentJobs]);
    }
    if (Get.isRegistered<JobSearchController>()) {
      final c = Get.find<JobSearchController>();
      mirror(c.jobsList);
      c.update([GetBuilderIDs.recentJobs]);
    }
  }

  /// Updates the Saved tab: drops an unsaved job, or reloads silently after a
  /// new save (the full job data is only available from the server).
  static void syncSavedTab(String id, bool saved) {
    if (!Get.isRegistered<SavedJobsController>()) return;
    final c = Get.find<SavedJobsController>();
    if (saved) {
      c.getSavedJobs(silent: true);
    } else {
      c.jobsList?.data?.removeWhere((j) => j.id == id);
      c.update([GetBuilderIDs.savedJobs]);
    }
  }
}

/// Optimistic save / unsave for job cards: the card updates immediately, the
/// API call runs in the background and the change is rolled back on failure.
mixin SaveJobMixin on GetxController {
  JobsProvider get jobsProvider;

  Future<void> toggleSaveJob(PharmacyJobModel job) async {
    final id = job.id;
    // Ignore double taps, also across screens.
    if (id == null || SavedJobsSync.pending.containsKey(id)) return;
    final wasSaved = job.isSaved ?? false;
    SavedJobsSync.pending[id] = !wasSaved;

    SavedJobsSync.mirrorToJobLists(id, !wasSaved);
    try {
      final result = wasSaved
          ? await jobsProvider.removeSavedJob(jobId: id)
          : await jobsProvider.saveJob(jobId: id);
      if (!result.success) {
        SavedJobsSync.mirrorToJobLists(id, wasSaved);
        showCustomSnackBar(title: result.message, isError: true);
        return;
      }
      showCustomSnackBar(title: result.message, isError: false);
      SavedJobsSync.syncSavedTab(id, !wasSaved);
    } catch (e) {
      SavedJobsSync.mirrorToJobLists(id, wasSaved);
      showCustomSnackBar(
        title: e is ApiException ? e.message : LocalKeys.kSomethingWentWrong.tr,
        isError: true,
      );
    } finally {
      SavedJobsSync.pending.remove(id);
    }
  }
}

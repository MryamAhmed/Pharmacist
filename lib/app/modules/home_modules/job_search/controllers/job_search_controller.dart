import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/exceptions/api_exception.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/values/localization/route_parameters.dart';
import '../../../../data/models/jobs_list_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../routes/app_pages.dart';

class JobSearchController extends GetxController {
  List<dynamic> quickFilters = [
    "Senior",
    Assets.images.icons.bed,
    '+0 Years',
    '+4 Years',
  ];
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  PharmacyJobsList? jobsList;
  bool isLoadingJobs = false;
  List<int> selectedFilters = [0];
  @override
  void onInit() {
    super.onInit();
    getJobs();
  }

  @override
  void onReady() {
    super.onReady();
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
  void onClose() {
    super.onClose();
  }

  bool isFilterSelected(int index) {
    return (selectedFilters.contains(index));
  }

  void setFilter(int index) {
    if (selectedFilters.contains(index)) {
      selectedFilters.remove(index);
    } else {
      selectedFilters.add(index);
    }
    update([GetBuilderIDs.quickFiltersList]);
  }

  void navigateToJobDetails(String? jobId) {
    Get.toNamed(Routes.JOB_DETAILS, arguments: {RouteParameters.jobId: jobId});
  }

  void navigateToSetFilter() {
    Get.toNamed(Routes.SET_FILTER);
  }

  /// Toggles the saved state of [job] (POST save / remove) and updates the
  /// card in place on success, without reloading the whole list.
  Future<void> onTapSave(PharmacyJobModel job) async {
    final jobId = job.id;
    if (jobId == null) return;
    final wasSaved = job.isSaved ?? false;
    try {
      final result = wasSaved
          ? await jobsProvider.removeSavedJob(jobId: jobId)
          : await jobsProvider.saveJob(jobId: jobId);
      showCustomSnackBar(title: result.message, isError: !result.success);
      if (result.success) {
        job.isSaved = !wasSaved;
        update([GetBuilderIDs.recentJobs]);
      }
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message, isError: true);
      }
    }
  }

  void setJobsFromFilter(PharmacyJobsList? jobs) async {
    jobsList = jobs;
    update([GetBuilderIDs.recentJobs]);
  }
}

import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';

import '../../../../core/exceptions/api_exception.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/save_job_mixin.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/values/localization/route_parameters.dart';
import '../../../../data/models/job_filter_state.dart';
import '../../../../data/models/jobs_list_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../routes/app_pages.dart';

class JobSearchController extends GetxController with SaveJobMixin {
  @override
  final JobsProvider jobsProvider = Get.find<JobsProvider>();
  PharmacyJobsList? jobsList;
  bool isLoadingJobs = false;

  /// Filter currently applied (empty = all jobs). Shown as removable chips.
  JobFilterState filter = JobFilterState();

  /// The list is shown in the server order; the sort button reverses it.
  bool isReversed = false;

  @override
  void onInit() {
    super.onInit();
    getJobs();
  }

  /// Loads jobs with the current filter. [showLoader] is false for
  /// pull-to-refresh, which has its own indicator and keeps the list visible.
  Future<void> getJobs({bool showLoader = true}) async {
    try {
      if (showLoader) {
        isLoadingJobs = true;
        update([GetBuilderIDs.recentJobs]);
      }
      final result = await jobsProvider.getJobsList(
        filter: filter.isEmpty ? null : filter.toRequest(),
      );
      if (result.data != null) {
        jobsList = result.data;
        if (isReversed) {
          jobsList!.data = jobsList!.data?.reversed.toList();
        }
      }
    } catch (e) {
      log(e.toString());
      if (e is ApiException) showCustomSnackBar(title: e.message);
    } finally {
      isLoadingJobs = false;
      update([GetBuilderIDs.recentJobs]);
    }
  }

  List<ActiveFilter> get activeFilters => filter.activeFilters(
    yearsLabel: LocalKeys.kYears.tr,
  );

  /// Called by the filter screen: stores the selection and searches again.
  Future<void> applyFilter(JobFilterState newFilter) async {
    filter = newFilter;
    update([GetBuilderIDs.quickFiltersList]);
    await getJobs();
  }

  /// Removes one chip and searches again without that item.
  void removeFilter(ActiveFilter item) {
    item.remove(filter);
    update([GetBuilderIDs.quickFiltersList]);
    getJobs();
  }

  void toggleSortOrder() {
    isReversed = !isReversed;
    final list = jobsList?.data;
    if (list != null) jobsList!.data = list.reversed.toList();
    update([GetBuilderIDs.jobSortButton, GetBuilderIDs.recentJobs]);
  }

  void navigateToJobDetails(String? jobId, {bool isSaved = false}) {
    Get.toNamed(Routes.JOB_DETAILS, arguments: {
        RouteParameters.jobId: jobId,
        RouteParameters.isSaved: isSaved,
      });
  }

  void navigateToSetFilter() {
    Get.toNamed(Routes.SET_FILTER);
  }
}

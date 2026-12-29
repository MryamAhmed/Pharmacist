import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/job_search_controller.dart';

import '../../../../core/utliz/close_route.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/job_filter_state.dart';
import '../../../../data/models/lookup_response_model.dart';
import '../../../../data/providers/jobs_provider.dart';
import '../../../../data/providers/lookups_provider.dart';
import '../../../../data/providers/profile_provider.dart';

class SetFilterController extends GetxController {
  final ProfileProvider profileProvider = Get.find<ProfileProvider>();
  final LookupsProvider lookupsProvider = Get.find<LookupsProvider>();
  final JobsProvider jobsProvider = Get.find<JobsProvider>();

  final TextEditingController experienceController = TextEditingController();
  final FocusNode experienceFocusNode = FocusNode();
  LookupResponseModelList? cities;
  LookupResponseModelList? positionLevel;
  LookupResponseModelList? jobTypes;
  LookupResponseModelList? workPlaces;

  List<LookupResponseModel> selectedJobTypes = [];
  List<LookupResponseModel> selectedWorkPlaces = [];
  LookupResponseModel? selectedCity;
  LookupResponseModel? selectedPositionLevel;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RangeValues salaryRange = _defaultSalaryRange;

  bool isLoadingCities = false;
  bool isLoadingJobTypes = false;
  bool isLoadingWorkPlaces = false;
  bool isLoadingPositionLevels = false;
  bool isLoadingApply = false;

  // A failed lookup shows a retry instead of an empty list.
  bool citiesFailed = false;
  bool jobTypesFailed = false;
  bool workPlacesFailed = false;
  bool positionLevelsFailed = false;

  bool get isLoadingLookups =>
      isLoadingCities ||
      isLoadingJobTypes ||
      isLoadingWorkPlaces ||
      isLoadingPositionLevels;

  static const RangeValues _defaultSalaryRange = RangeValues(10, 40);
  bool salaryTouched = false;

  @override
  void onInit() {
    super.onInit();
    _restoreCurrentFilter();
    getCities();
    getJobTypes();
    getPositionLevels();
    getWorkPlaceTypes();
  }

  /// Reopening the screen shows what is currently applied. This happens before
  /// the lookups load, so a failed one does not drop its selection.
  void _restoreCurrentFilter() {
    if (!Get.isRegistered<JobSearchController>()) return;
    final current = Get.find<JobSearchController>().filter;
    if (current.isEmpty) return;
    selectedCity = current.city;
    selectedPositionLevel = current.positionLevel;
    selectedJobTypes = List.of(current.jobTypes);
    selectedWorkPlaces = List.of(current.workPlaces);
    if (current.salary != null) {
      salaryRange = current.salary!;
      salaryTouched = true;
    }
    experienceController.text = current.experience?.toString() ?? '';
  }

  /// The selected models come from an older request, so they are matched by id
  /// against the new list (the dropdowns compare by instance).
  LookupResponseModel? _match(
    LookupResponseModelList? list,
    LookupResponseModel? selected,
  ) => selected == null
      ? null
      : list?.data?.firstWhereOrNull((e) => e.id == selected.id);

  List<LookupResponseModel> _matchAll(
    LookupResponseModelList? list,
    List<LookupResponseModel> selected,
  ) => (list?.data ?? [])
      .where((e) => selected.any((x) => x.id == e.id))
      .toList();

  Future<void> getCities() async {
    isLoadingCities = true;
    citiesFailed = false;
    update([GetBuilderIDs.selectCity, GetBuilderIDs.applyButton]);
    try {
      final result = await profileProvider.getCities();
      if (result.data != null) {
        cities = result.data!;
        selectedCity = _match(cities, selectedCity);
      } else {
        citiesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      citiesFailed = true;
    } finally {
      isLoadingCities = false;
      update([GetBuilderIDs.selectCity, GetBuilderIDs.applyButton]);
    }
  }

  Future<void> getJobTypes() async {
    isLoadingJobTypes = true;
    jobTypesFailed = false;
    update([GetBuilderIDs.jobTypeSelect, GetBuilderIDs.applyButton]);
    try {
      final result = await lookupsProvider.getJobTypes();
      if (result.data != null) {
        jobTypes = result.data!;
        selectedJobTypes = _matchAll(jobTypes, selectedJobTypes);
      } else {
        jobTypesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      jobTypesFailed = true;
    } finally {
      isLoadingJobTypes = false;
      update([GetBuilderIDs.jobTypeSelect, GetBuilderIDs.applyButton]);
    }
  }

  Future<void> getWorkPlaceTypes() async {
    isLoadingWorkPlaces = true;
    workPlacesFailed = false;
    update([GetBuilderIDs.workPlaceSelect, GetBuilderIDs.applyButton]);
    try {
      final result = await lookupsProvider.getWorkplaceTypes();
      if (result.data != null) {
        workPlaces = result.data!;
        selectedWorkPlaces = _matchAll(workPlaces, selectedWorkPlaces);
      } else {
        workPlacesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      workPlacesFailed = true;
    } finally {
      isLoadingWorkPlaces = false;
      update([GetBuilderIDs.workPlaceSelect, GetBuilderIDs.applyButton]);
    }
  }

  Future<void> getPositionLevels() async {
    isLoadingPositionLevels = true;
    positionLevelsFailed = false;
    update([GetBuilderIDs.selectPositionLevel, GetBuilderIDs.applyButton]);
    try {
      final result = await lookupsProvider.getPositionLevels();
      if (result.data != null) {
        positionLevel = result.data!;
        selectedPositionLevel = _match(positionLevel, selectedPositionLevel);
      } else {
        positionLevelsFailed = true;
      }
    } catch (e) {
      log(e.toString());
      positionLevelsFailed = true;
    } finally {
      isLoadingPositionLevels = false;
      update([GetBuilderIDs.selectPositionLevel, GetBuilderIDs.applyButton]);
    }
  }

  /// Clears every selection on this screen; Apply then shows all jobs.
  void onReset() {
    selectedCity = null;
    selectedPositionLevel = null;
    selectedJobTypes = [];
    selectedWorkPlaces = [];
    salaryRange = _defaultSalaryRange;
    salaryTouched = false;
    experienceController.clear();
    update([
      GetBuilderIDs.selectCity,
      GetBuilderIDs.selectPositionLevel,
      GetBuilderIDs.jobTypeSelect,
      GetBuilderIDs.workPlaceSelect,
      GetBuilderIDs.salaryRangeSlider,
    ]);
  }

  void onSelectCity(LookupResponseModel? value) {
    selectedCity = value;
    update([GetBuilderIDs.selectCity]);
  }

  void onSelectPositionLevel(LookupResponseModel? value) {
    selectedPositionLevel = value;
    update([GetBuilderIDs.selectPositionLevel]);
  }

  void onSelectTypes(List<LookupResponseModel> list) {
    selectedJobTypes = list;
    update([GetBuilderIDs.jobTypeSelect]);
  }

  void onSelectWorkPlaces(List<LookupResponseModel> list) {
    selectedWorkPlaces = list;
    update([GetBuilderIDs.workPlaceSelect]);
  }

  void updateSalaryRange(RangeValues values) {
    salaryRange = values;
    salaryTouched = true;
    update([GetBuilderIDs.salaryRangeSlider]);
  }

  void onApply() async {
    if (isLoadingApply || isLoadingLookups) return;
    try {
      isLoadingApply = true;
      update([GetBuilderIDs.applyButton]);
      final state = JobFilterState(
        city: selectedCity,
        jobTypes: List.of(selectedJobTypes),
        workPlaces: List.of(selectedWorkPlaces),
        positionLevel: selectedPositionLevel,
        // The slider always has a value; only count it once it was moved.
        salary: salaryTouched ? salaryRange : null,
        experience: int.tryParse(experienceController.text.trim()),
      );
      await Get.find<JobSearchController>().applyFilter(state);
      // The user may have left while the search was running.
      if (!isClosed) closeRoute();
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      isLoadingApply = false;
      update([GetBuilderIDs.applyButton]);
    }
  }
}

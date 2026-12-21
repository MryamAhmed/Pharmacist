import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/job_search_controller.dart';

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

  static const RangeValues _defaultSalaryRange = RangeValues(10, 40);
  bool salaryTouched = false;

  @override
  void onInit() {
    super.onInit();
    _loadLookupsAndRestore();
  }

  Future<void> _loadLookupsAndRestore() async {
    await Future.wait([
      getCities(),
      getJobTypes(),
      getPositionLevels(),
      getWorkPlaceTypes(),
    ]);
    _restoreCurrentFilter();
  }

  /// Reopening the screen shows what is currently applied. The saved models
  /// come from an older request, so they are matched by id against the new
  /// lists (the dropdowns compare by instance).
  void _restoreCurrentFilter() {
    if (!Get.isRegistered<JobSearchController>()) return;
    final current = Get.find<JobSearchController>().filter;
    if (current.isEmpty) return;
    selectedCity = cities?.data?.firstWhereOrNull(
      (e) => e.id == current.city?.id,
    );
    selectedPositionLevel = positionLevel?.data?.firstWhereOrNull(
      (e) => e.id == current.positionLevel?.id,
    );
    selectedJobTypes = (jobTypes?.data ?? [])
        .where((e) => current.jobTypes.any((x) => x.id == e.id))
        .toList();
    selectedWorkPlaces = (workPlaces?.data ?? [])
        .where((e) => current.workPlaces.any((x) => x.id == e.id))
        .toList();
    if (current.salary != null) {
      salaryRange = current.salary!;
      salaryTouched = true;
    }
    experienceController.text = current.experience?.toString() ?? '';
    update([
      GetBuilderIDs.selectCity,
      GetBuilderIDs.selectPositionLevel,
      GetBuilderIDs.jobTypeSelect,
      GetBuilderIDs.workPlaceSelect,
      GetBuilderIDs.salaryRangeSlider,
    ]);
  }

  Future<void> getCities() async {
    isLoadingCities = true;
    update([GetBuilderIDs.selectCity]);
    try {
      final result = await profileProvider.getCities();
      if (result.data != null) {
        cities = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingCities = false;
      update([GetBuilderIDs.selectCity]);
    }
  }

  Future<void> getJobTypes() async {
    isLoadingJobTypes = true;
    update([GetBuilderIDs.jobTypeSelect]);
    try {
      final result = await lookupsProvider.getJobTypes();
      if (result.data != null) {
        jobTypes = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingJobTypes = false;
      update([GetBuilderIDs.jobTypeSelect]);
    }
  }

  Future<void> getWorkPlaceTypes() async {
    isLoadingWorkPlaces = true;
    update([GetBuilderIDs.workPlaceSelect]);
    try {
      final result = await lookupsProvider.getWorkplaceTypes();
      if (result.data != null) {
        workPlaces = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingWorkPlaces = false;
      update([GetBuilderIDs.workPlaceSelect]);
    }
  }

  Future<void> getPositionLevels() async {
    isLoadingPositionLevels = true;
    update([GetBuilderIDs.selectPositionLevel]);
    try {
      final result = await lookupsProvider.getPositionLevels();
      if (result.data != null) {
        positionLevel = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingPositionLevels = false;
      update([GetBuilderIDs.selectPositionLevel]);
    }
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
    if (isLoadingApply) return;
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
      Get.back();
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      isLoadingApply = false;
      update([GetBuilderIDs.applyButton]);
    }
  }
}

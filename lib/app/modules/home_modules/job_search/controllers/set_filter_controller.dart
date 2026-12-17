import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/job_search_controller.dart';

import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/job_filter_request_model.dart';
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
  LookupResponseModelList? categories;
  LookupResponseModelList? subCategories;
  LookupResponseModelList? cities;
  LookupResponseModelList? positionLevel;
  LookupResponseModelList? jobTypes;
  LookupResponseModelList? workPlaces;

  List<LookupResponseModel> selectedJobTypes = [];
  List<LookupResponseModel> selectedWorkPlaces = [];
  LookupResponseModel? selectedCategory;
  LookupResponseModel? selectedSubCategory;
  LookupResponseModel? selectedCity;
  LookupResponseModel? selectedPositionLevel;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RangeValues salaryRange = const RangeValues(10, 40);

  bool isLoadingCategories = false;
  bool isLoadingSubCategories = false;
  bool isLoadingCities = false;
  bool isLoadingJobTypes = false;
  bool isLoadingWorkPlaces = false;
  bool isLoadingPositionLevels = false;
  bool isLoadingApply = false;

  @override
  void onInit() {
    super.onInit();
    getCategories();
    getSubCategories();
    getCities();
    getJobTypes();
    getPositionLevels();
    getWorkPlaceTypes();
  }

  Future<void> getCategories() async {
    isLoadingCategories = true;
    update([GetBuilderIDs.selectCategory]);
    try {
      final result = await lookupsProvider.getCategories();
      if (result.data != null) {
        categories = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingCategories = false;
      update([GetBuilderIDs.selectCategory]);
    }
  }

  Future<void> getSubCategories() async {
    isLoadingSubCategories = true;
    update([GetBuilderIDs.selectSubCategory]);
    try {
      final result = await lookupsProvider.getSubCategories();
      if (result.data != null) {
        subCategories = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingSubCategories = false;
      update([GetBuilderIDs.selectSubCategory]);
    }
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

  void onSelectCategory(LookupResponseModel? value) {
    selectedCategory = value;
    update([GetBuilderIDs.selectCategory]);
  }

  void onSelectSubCategory(LookupResponseModel? value) {
    selectedSubCategory = value;
    update([GetBuilderIDs.selectSubCategory]);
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
    update([GetBuilderIDs.salaryRangeSlider]);
  }

  void onApply() async {
    try {
      isLoadingApply = true;
      update([GetBuilderIDs.applyButton]);
      final result = await jobsProvider.getJobsList(
        filter: JobFilterRequest(
          cityId: selectedCity?.id,
          categoryId: selectedCategory?.id,
          minHourRate: salaryRange.start.toInt(),
          maxHourRate: salaryRange.end.toInt(),
          jobType: selectedJobTypes.map((e) => e.id ?? 0).toList(),
          positionLevel: selectedPositionLevel?.id,
          workplaceType: selectedWorkPlaces.map((e) => e.id ?? 0).toList(),
        ),
      );
      if (result.success) {
        if (Get.isRegistered<JobSearchController>()) {
          Get.find<JobSearchController>().setJobsFromFilter(result.data);
        }
        Get.back();
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      isLoadingApply = false;
      update([GetBuilderIDs.applyButton]);
    }
  }
}

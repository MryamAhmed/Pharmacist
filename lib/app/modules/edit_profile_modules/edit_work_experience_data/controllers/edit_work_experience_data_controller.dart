import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/models/experience_request_model.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';

import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../data/models/experience_entry_model.dart';
import '../../../../data/services/auth_service.dart';

class EditWorkExperienceDataController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final AuthService authService = Get.find<AuthService>();
  final JobExperienceProvider jobExperienceProvider =
      Get.find<JobExperienceProvider>();
  int? currentPosition = 0;
  List<ExperienceFormDataModel> jobs = [];
  bool isSaveLoading = false;

  @override
  void onInit() {
    super.onInit();
    setCurrentJobs();
  }

  void setCurrentJobs() {
    // Cached profile: fields are filled synchronously, no loading delay.
    if (authService.profileDetailsModel?.workExperience == null) {
      return;
    }
    if (authService.profileDetailsModel!.workExperience!.isEmpty) {
      jobs.add(ExperienceFormDataModel());
    } else {
      authService.profileDetailsModel!.workExperience!.forEach((element) {
        jobs.add(ExperienceFormDataModel());
        jobs.last.companyController.text = element.pharmacyName ?? "";
        jobs.last.jobTitleController.text = element.jobTitle ?? "";
        jobs.last.startDateController.text = element.startDate ?? "";
        jobs.last.endDateController.text = element.endDate ?? "";
        if (element.isCurrent ?? false) {
          currentPosition = jobs.length - 1;
        } else {
          currentPosition = null;
        }
      });
    }
    update([
      GetBuilderIDs.experienceJobs,
      GetBuilderIDs.currentPositionCheckBox,
    ]);
  }

  void addJob() {
    jobs.add(ExperienceFormDataModel());
    update([GetBuilderIDs.experienceJobs]);
  }

  void removeJob(int index) {
    jobs.removeAt(index);
    if (currentPosition == index) {
      currentPosition = null;
    }
    update([
      GetBuilderIDs.experienceJobs,
      GetBuilderIDs.currentPositionCheckBox,
    ]);
  }

  void pickStartDate(int index) async {
    PickDateUtil.pickDate(
      lastDate: DateTime.now(),
      resultCallBack: (date) {
        jobs[index].startDateController.text = date.toIso8601String();
      },
      context: Get.context!,
    );
  }

  void pickEndDate(int index) async {
    if (index == currentPosition) return;
    PickDateUtil.pickDate(
      lastDate: DateTime.now(),
      firstDate: DateTime.tryParse(jobs[index].startDateController.text),
      resultCallBack: (date) {
        jobs[index].endDateController.text = date.toIso8601String();
      },
      context: Get.context!,
    );
  }

  void onChangeCurrentPosition(int index, bool? value) {
    if (currentPosition == index) {
      currentPosition = null;
    } else {
      currentPosition = index;
      jobs[index].endDateController.clear();
    }
    update([GetBuilderIDs.currentPositionCheckBox]);
  }

  bool validateDates() {
    for (int i = 0; i < jobs.length; i++) {
      if (currentPosition == i) continue;

      final startText = jobs[i].startDateController.text;
      final endText = jobs[i].endDateController.text;
      final startDate = DateTime.tryParse(startText);
      final endDate = DateTime.tryParse(endText);

      if (startDate == null || endDate == null) {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong);
        return false;
      }

      if (endDate.isBefore(startDate)) {
        showCustomSnackBar(title: LocalKeys.kEndDateValidationError.tr);
        return false;
      }
    }

    return true;
  }

  void onTapSave() async {
    if (isSaveLoading) return;
    if (formKey.currentState!.validate() && validateDates()) {
      try {
        isSaveLoading = true;
        update([GetBuilderIDs.experienceSaveButton]);
        final result = await jobExperienceProvider.updateJobExperience(
          experiencesList: jobs.asMap().entries.map((entry) {
            final index = entry.key;
            final e = entry.value;

            return ExperienceRequestModel(
              pharmacyName: e.companyController.text,
              jobTitle: e.jobTitleController.text,
              startDate: e.startDateController.text,
              endDate: e.endDateController.text,
              isCurrent: index == currentPosition,
            );
          }).toList(),
        );
        if (result.success) {
          Get.back(result: true);
        }
        showCustomSnackBar(title: result.message, isError: !result.success);
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong);
      } finally {
        isSaveLoading = false;
        update([GetBuilderIDs.experienceSaveButton]);
      }
    }
  }
}

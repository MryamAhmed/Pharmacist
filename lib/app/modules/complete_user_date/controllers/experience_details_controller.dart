import 'dart:developer';

import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/utliz/date_formatter.dart';
import '../../../core/utliz/pick_date_util.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../data/models/experience_entry_model.dart';
import '../../../data/models/experience_request_model.dart';
import '../../../data/providers/job_experience_provider.dart';

class ExperienceDetailsController extends GetxController {
  final JobExperienceProvider jobExperienceProvider =
      Get.find<JobExperienceProvider>();
  int? currentPosition;
  List<ExperienceFormDataModel> jobs = [ExperienceFormDataModel()];
  bool isSaveLoading = false;

  /// The picked dates; the text fields only show them formatted.
  final Map<ExperienceFormDataModel, DateTime> startDates = {};
  final Map<ExperienceFormDataModel, DateTime> endDates = {};
  final List<ExperienceFormDataModel> _removedJobs = [];

  void addJob() {
    jobs.add(ExperienceFormDataModel());
    update([GetBuilderIDs.experienceJobs]);
  }

  void removeJob(int index) {
    final job = jobs.removeAt(index);
    // Disposed in onClose: its fields are still on screen until the rebuild.
    _removedJobs.add(job);
    startDates.remove(job);
    endDates.remove(job);
    final current = currentPosition;
    if (current == index) {
      currentPosition = null;
    } else if (current != null && current > index) {
      currentPosition = current - 1;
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
        startDates[jobs[index]] = date;
        jobs[index].startDateController.text =
            DateFormatter.formatDateToMMMYYYY(date: date);
      },
      context: Get.context!,
    );
  }

  void pickEndDate(int index) async {
    if (index == currentPosition) return;
    PickDateUtil.pickDate(
      lastDate: DateTime.now(),
      firstDate: startDates[jobs[index]],
      resultCallBack: (date) {
        endDates[jobs[index]] = date;
        jobs[index].endDateController.text =
            DateFormatter.formatDateToMMMYYYY(date: date);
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
      endDates.remove(jobs[index]);
    }
    update([GetBuilderIDs.currentPositionCheckBox]);
  }

  bool validateDates() {
    for (int i = 0; i < jobs.length; i++) {
      if (currentPosition == i) continue;

      final startDate = startDates[jobs[i]];
      final endDate = endDates[jobs[i]];

      if (startDate == null || endDate == null) {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
        return false;
      }

      if (endDate.isBefore(startDate)) {
        showCustomSnackBar(title: LocalKeys.kEndDateValidationError.tr);
        return false;
      }
    }

    return true;
  }

  Future<bool> onTapSave() async {
    if (isSaveLoading) return false;
    if (validateDates()) {
      try {
        isSaveLoading = true;
        final result = await jobExperienceProvider.updateJobExperience(
          experiencesList: jobs.asMap().entries.map((entry) {
            final index = entry.key;
            final e = entry.value;

            return ExperienceRequestModel(
              pharmacyName: e.companyController.text,
              jobTitle: e.jobTitleController.text,
              startDate: startDates[e]?.toIso8601String() ?? '',
              endDate: endDates[e]?.toIso8601String() ?? '',
              isCurrent: index == currentPosition,
            );
          }).toList(),
        );
        showCustomSnackBar(title: result.message, isError: !result.success);
        return result.success;
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: ApiException.messageOf(e));
        return false;
      } finally {
        isSaveLoading = false;
      }
    }

    return false;
  }

  @override
  void onClose() {
    for (final job in [...jobs, ..._removedJobs]) {
      job.companyController.dispose();
      job.jobTitleController.dispose();
      job.startDateController.dispose();
      job.endDateController.dispose();
    }
    super.onClose();
  }
}

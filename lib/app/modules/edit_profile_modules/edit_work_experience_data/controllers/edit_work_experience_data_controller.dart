import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/models/experience_request_model.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';

import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/date_formatter.dart';
import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../data/models/experience_entry_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../shared/profile_editor.dart';

/// Keeps the dates as they are sent to the server; the text fields only show
/// them formatted.
class EditExperienceFormData extends ExperienceFormDataModel {
  String startDate = '';
  String endDate = '';

  void setStartDate(String value) {
    startDate = value;
    startDateController.text = _display(value);
  }

  void setEndDate(String value) {
    endDate = value;
    endDateController.text = _display(value);
  }

  static String _display(String value) {
    final formatted = DateFormatter.formatDateToMMMYYYY(stringDate: value);
    return formatted.isEmpty ? value : formatted;
  }
}

class EditWorkExperienceDataController extends GetxController
    with ProfileEditorMixin {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  final AuthService authService = Get.find<AuthService>();
  final JobExperienceProvider jobExperienceProvider =
      Get.find<JobExperienceProvider>();
  int? currentPosition;
  List<EditExperienceFormData> jobs = [];

  @override
  String get saveButtonId => GetBuilderIDs.experienceSaveButton;

  @override
  Object? get formValues => [
    currentPosition,
    for (final job in jobs)
      [
        job.companyController.text,
        job.jobTitleController.text,
        job.startDate,
        job.endDate,
      ],
  ];

  @override
  void onInit() {
    super.onInit();
    initEditor();
  }

  @override
  Future<bool> loadForm() async {
    // Cached profile: fields are filled synchronously, no loading delay.
    jobs = [];
    currentPosition = null;
    for (final element
        in authService.profileDetailsModel?.workExperience ?? []) {
      final job = EditExperienceFormData()
        ..companyController.text = element.pharmacyName ?? ""
        ..jobTitleController.text = element.jobTitle ?? ""
        ..setStartDate(element.startDate ?? "")
        ..setEndDate(element.endDate ?? "");
      if (element.isCurrent ?? false) currentPosition = jobs.length;
      jobs.add(job);
    }
    if (jobs.isEmpty) jobs.add(EditExperienceFormData());
    update([
      GetBuilderIDs.experienceJobs,
      GetBuilderIDs.currentPositionCheckBox,
    ]);
    return true;
  }

  void addJob() {
    jobs.add(EditExperienceFormData());
    update([GetBuilderIDs.experienceJobs]);
  }

  Future<void> removeJob(int index) async {
    final job = jobs[index];
    if (!await askToConfirm(
      LocalKeys.kDeleteExperienceMessage.tr,
      LocalKeys.kDelete.tr,
    )) {
      return;
    }
    final position = jobs.indexOf(job);
    if (position < 0) return;
    jobs.removeAt(position);
    final current = currentPosition;
    if (current == position) {
      currentPosition = null;
    } else if (current != null && current > position) {
      currentPosition = current - 1;
    }
    update([
      GetBuilderIDs.experienceJobs,
      GetBuilderIDs.currentPositionCheckBox,
    ]);
  }

  /// The picker asserts that its initial date is inside the allowed range.
  DateTime _initialDate(String saved, DateTime? first, DateTime last) {
    final date = DateTime.tryParse(saved) ?? last;
    if (first != null && date.isBefore(first)) return first;
    return date.isAfter(last) ? last : date;
  }

  void pickStartDate(int index) async {
    final job = jobs[index];
    final now = DateTime.now();
    PickDateUtil.pickDate(
      lastDate: now,
      initialDate: _initialDate(job.startDate, null, now),
      resultCallBack: (date) => job.setStartDate(date.toIso8601String()),
      context: Get.context!,
    );
  }

  void pickEndDate(int index) async {
    if (index == currentPosition) return;
    final job = jobs[index];
    final now = DateTime.now();
    var first = DateTime.tryParse(job.startDate);
    if (first != null && first.isAfter(now)) first = null;
    PickDateUtil.pickDate(
      lastDate: now,
      firstDate: first,
      initialDate: _initialDate(job.endDate, first, now),
      resultCallBack: (date) => job.setEndDate(date.toIso8601String()),
      context: Get.context!,
    );
  }

  void onChangeCurrentPosition(int index, bool? value) {
    if (currentPosition == index) {
      currentPosition = null;
    } else {
      currentPosition = index;
      jobs[index].setEndDate('');
    }
    update([GetBuilderIDs.currentPositionCheckBox]);
  }

  bool validateDates() {
    for (int i = 0; i < jobs.length; i++) {
      if (currentPosition == i) continue;

      final startDate = DateTime.tryParse(jobs[i].startDate);
      final endDate = DateTime.tryParse(jobs[i].endDate);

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

  Future<void> onTapSave() async {
    // The form does not exist while loading.
    if (!canSave) return;
    if (!formKey.currentState!.validate() || !validateDates()) return;
    await runSave(
      () => jobExperienceProvider.updateJobExperience(
        experiencesList: jobs.asMap().entries.map((entry) {
          final index = entry.key;
          final job = entry.value;

          return ExperienceRequestModel(
            pharmacyName: job.companyController.text,
            jobTitle: job.jobTitleController.text,
            startDate: job.startDate,
            endDate: job.endDate,
            isCurrent: index == currentPosition,
          );
        }).toList(),
      ),
    );
  }
}

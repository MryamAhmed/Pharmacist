import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/education_request_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/providers/education_provider.dart';

import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';

class EditEducationDataController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController graduationYearController = TextEditingController();
  FocusNode graduationYearFocusNode = FocusNode();
  TextEditingController specializationController = TextEditingController();
  FocusNode specializationFocusNode = FocusNode();
  DateTime? selectedYear;

  EducationProvider eductionProvider = Get.find<EducationProvider>();
  bool isLoadingDegrees = false;
  bool isLoadingGraduationLevels = false;
  bool isLoadingUniversities = false;
  bool isLoadingFaculties = false;

  LookupResponseModel? selectedUniversity;
  LookupResponseModel? selectedFaculty;
  LookupResponseModel? selectedLastDegree;
  LookupResponseModel? selectedGraduationLevel;
  LookupResponseModelList? universities;
  LookupResponseModelList? faculties;
  LookupResponseModelList? lastDegrees;
  LookupResponseModelList? graduationLevels;
  bool isSaveLoading = false;

  @override
  void onInit() {
    super.onInit();
    getUniversities();
    getDegrees();
    getGraduationLevels();
  }

  Future<void> getUniversities() async {
    isLoadingUniversities = true;
    update([GetBuilderIDs.universitySelectButton]);
    try {
      final result = await eductionProvider.getUniversities();
      if (result.data != null) {
        universities = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingUniversities = false;
      update([GetBuilderIDs.universitySelectButton]);
    }
  }

  Future<void> getFaculties(int universityId) async {
    selectedFaculty = null;
    isLoadingFaculties = true;
    update([GetBuilderIDs.facultySelectButton]);
    try {
      final result = await eductionProvider.getFaculties(universityId);
      if (result.data != null) {
        faculties = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingFaculties = false;
      update([GetBuilderIDs.facultySelectButton]);
    }
  }

  Future<void> getDegrees() async {
    isLoadingDegrees = true;
    update([GetBuilderIDs.lastDegreeSelectButton]);
    try {
      final result = await eductionProvider.getDegrees();
      if (result.data != null) {
        lastDegrees = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingDegrees = false;
      update([GetBuilderIDs.lastDegreeSelectButton]);
    }
  }

  Future<void> getGraduationLevels() async {
    isLoadingGraduationLevels = true;
    update([GetBuilderIDs.graduationLevelSelectButton]);
    try {
      final result = await eductionProvider.getGraduationLevels();
      if (result.data != null) {
        graduationLevels = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingGraduationLevels = false;
      update([GetBuilderIDs.graduationLevelSelectButton]);
    }
  }

  void onSelectUniversity(LookupResponseModel? value) {
    selectedUniversity = value;
    update([GetBuilderIDs.universitySelectButton]);
    if (selectedUniversity?.id != null) getFaculties(selectedUniversity!.id!);
  }

  void onSelectFaculty(LookupResponseModel? value) {
    selectedFaculty = value;
    update([GetBuilderIDs.facultySelectButton]);
  }

  void onSelectLastDegree(LookupResponseModel? value) {
    selectedLastDegree = value;
    update([GetBuilderIDs.lastDegreeSelectButton]);
  }

  Future<void> showYearPickerDialog(BuildContext context) async {
    PickDateUtil.pickYearOnly(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(DateTime.now().year + 5),
      initialDate: selectedYear ?? DateTime.now(),
      onChanged: (date) {
        selectedYear = date;
        graduationYearController.text = date.year.toString();
      },
    );
  }

  void onSelectGraduationLevel(LookupResponseModel? value) {
    selectedGraduationLevel = value;
    update([GetBuilderIDs.graduationLevelSelectButton]);
  }

  bool checkRequiredFieldsIfFilled() {
    if (selectedUniversity == null ||
        selectedFaculty == null ||
        selectedLastDegree == null ||
        selectedGraduationLevel == null ||
        selectedYear == null) {
      showCustomSnackBar(title: LocalKeys.kPleaseFillAllRequiredFields.tr);
      return false;
    }
    return true;
  }

  void onTapSave() async {
    if (isSaveLoading) return;
    if (formKey.currentState!.validate() && checkRequiredFieldsIfFilled()) {
      try {
        isSaveLoading = true;
        update([GetBuilderIDs.educationSaveButton]);
        final result = await eductionProvider.updateEducationDetails(
          educationModel: EducationRequestModel(
            university: selectedUniversity?.id,
            faculty: selectedFaculty?.id,
            degree: selectedLastDegree?.id,
            specification: specializationController.text,
            graduationYear: selectedYear?.year,
            graduationLevel: selectedGraduationLevel?.id,
          ),
        );
        if (result.success) {
          Get.back();
        }
        showCustomSnackBar(title: result.message, isError: !result.success);
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong);
      } finally {
        isSaveLoading = false;
        update([GetBuilderIDs.educationSaveButton]);
      }
    }
  }
}

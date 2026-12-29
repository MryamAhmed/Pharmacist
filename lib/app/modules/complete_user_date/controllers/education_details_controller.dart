import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/utliz/pick_date_util.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../data/models/education_request_model.dart';
import '../../../data/models/lookup_response_model.dart';
import '../../../data/providers/education_provider.dart';

class EducationDetailsController extends GetxController {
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
  bool degreesFailed = false;
  bool graduationLevelsFailed = false;
  bool universitiesFailed = false;
  bool facultiesFailed = false;
  int _facultiesRequest = 0;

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
    universitiesFailed = false;
    update([GetBuilderIDs.universitySelectButton]);
    try {
      final result = await eductionProvider.getUniversities();
      if (result.data != null) {
        universities = result.data!;
      } else {
        universitiesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      universitiesFailed = true;
    } finally {
      isLoadingUniversities = false;
      update([GetBuilderIDs.universitySelectButton]);
    }
  }

  Future<void> getFaculties(int universityId) async {
    final request = ++_facultiesRequest;
    selectedFaculty = null;
    faculties = null;
    isLoadingFaculties = true;
    facultiesFailed = false;
    update([GetBuilderIDs.facultySelectButton]);
    try {
      final result = await eductionProvider.getFaculties(universityId);
      // Another university was picked while this one was loading.
      if (request != _facultiesRequest) return;
      if (result.data != null) {
        faculties = result.data!;
      } else {
        facultiesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      if (request != _facultiesRequest) return;
      facultiesFailed = true;
    }
    isLoadingFaculties = false;
    update([GetBuilderIDs.facultySelectButton]);
  }

  Future<void> getDegrees() async {
    isLoadingDegrees = true;
    degreesFailed = false;
    update([GetBuilderIDs.lastDegreeSelectButton]);
    try {
      final result = await eductionProvider.getDegrees();
      if (result.data != null) {
        lastDegrees = result.data!;
      } else {
        degreesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      degreesFailed = true;
    } finally {
      isLoadingDegrees = false;
      update([GetBuilderIDs.lastDegreeSelectButton]);
    }
  }

  Future<void> getGraduationLevels() async {
    isLoadingGraduationLevels = true;
    graduationLevelsFailed = false;
    update([GetBuilderIDs.graduationLevelSelectButton]);
    try {
      final result = await eductionProvider.getGraduationLevels();
      if (result.data != null) {
        graduationLevels = result.data!;
      } else {
        graduationLevelsFailed = true;
      }
    } catch (e) {
      log(e.toString());
      graduationLevelsFailed = true;
    } finally {
      isLoadingGraduationLevels = false;
      update([GetBuilderIDs.graduationLevelSelectButton]);
    }
  }

  void onSelectUniversity(LookupResponseModel? value) {
    if (value?.id == selectedUniversity?.id) return;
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

  Future<bool> onTapSave() async {
    if (isSaveLoading) return false;
    // Saving now would send empty values for lists that never arrived.
    if (universitiesFailed || facultiesFailed) {
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
      return false;
    }
    if (isLoadingUniversities ||
        isLoadingFaculties ||
        isLoadingDegrees ||
        isLoadingGraduationLevels) {
      return false;
    }
    try {
      isSaveLoading = true;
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

  @override
  void onClose() {
    graduationYearController.dispose();
    graduationYearFocusNode.dispose();
    specializationController.dispose();
    specializationFocusNode.dispose();
    super.onClose();
  }
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/education_request_model.dart';
import 'package:job_finder/app/data/models/education_response_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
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
  bool isInitializing = true;

  final AuthService authService = Get.find<AuthService>();

  // Lookup lists rarely change: keep them in memory between visits.
  static LookupResponseModelList? _universitiesCache;
  static LookupResponseModelList? _degreesCache;
  static LookupResponseModelList? _graduationLevelsCache;

  @override
  void onInit() {
    super.onInit();
    _fillFromProfile();
    _initLookups();
  }

  EducationResponseModel? get _education =>
      authService.profileDetailsModel?.education;

  /// Plain fields come straight from the cached profile (no waiting).
  void _fillFromProfile() {
    final education = _education;
    if (education == null) return;
    specializationController.text = education.specification ?? "";
    final year = education.graduationYear;
    if (year != null) {
      selectedYear = DateTime(year);
      graduationYearController.text = year.toString();
    }
  }

  /// The profile only holds names for the dropdowns, so once the options are
  /// loaded the saved ones are matched by name.
  Future<void> _initLookups() async {
    try {
      await _loadAndSelectLookups();
    } catch (e) {
      log(e.toString());
    } finally {
      isInitializing = false;
      update([GetBuilderIDs.editScreenInit]);
    }
  }

  Future<void> _loadAndSelectLookups() async {
    await Future.wait([
      getUniversities(),
      getDegrees(),
      getGraduationLevels(),
    ]);
    final education = _education;
    if (education == null) return;

    // Match by id (the API returns them); fall back to the name for older
    // payloads.
    LookupResponseModel? find(
      LookupResponseModelList? list,
      int? id,
      String? name,
    ) {
      final items = list?.data;
      if (items == null) return null;
      if (id != null) {
        final byId = items.firstWhereOrNull((e) => e.id == id);
        if (byId != null) return byId;
      }
      if (name == null) return null;
      final wanted = name.trim().toLowerCase();
      return items.firstWhereOrNull(
        (e) => (e.name ?? "").trim().toLowerCase() == wanted,
      );
    }

    selectedUniversity = find(
      universities,
      education.universityId,
      education.university,
    );
    selectedLastDegree = find(
      lastDegrees,
      education.degreeId,
      education.degree,
    );
    selectedGraduationLevel = find(
      graduationLevels,
      education.graduationLevelId,
      education.graduationLevel,
    );
    update([
      GetBuilderIDs.universitySelectButton,
      GetBuilderIDs.lastDegreeSelectButton,
      GetBuilderIDs.graduationLevelSelectButton,
    ]);

    // Faculties depend on the university.
    final universityId = selectedUniversity?.id;
    if (universityId != null) {
      await getFaculties(universityId);
      selectedFaculty = find(
        faculties,
        education.facultyId,
        education.faculty,
      );
      update([GetBuilderIDs.facultySelectButton]);
    }
  }

  Future<void> getUniversities() async {
    if (_universitiesCache != null) {
      universities = _universitiesCache;
      return;
    }
    isLoadingUniversities = true;
    update([GetBuilderIDs.universitySelectButton]);
    try {
      final result = await eductionProvider.getUniversities();
      if (result.data != null) {
        universities = result.data!;
        _universitiesCache = universities;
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
    if (_degreesCache != null) {
      lastDegrees = _degreesCache;
      return;
    }
    isLoadingDegrees = true;
    update([GetBuilderIDs.lastDegreeSelectButton]);
    try {
      final result = await eductionProvider.getDegrees();
      if (result.data != null) {
        lastDegrees = result.data!;
        _degreesCache = lastDegrees;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingDegrees = false;
      update([GetBuilderIDs.lastDegreeSelectButton]);
    }
  }

  Future<void> getGraduationLevels() async {
    if (_graduationLevelsCache != null) {
      graduationLevels = _graduationLevelsCache;
      return;
    }
    isLoadingGraduationLevels = true;
    update([GetBuilderIDs.graduationLevelSelectButton]);
    try {
      final result = await eductionProvider.getGraduationLevels();
      if (result.data != null) {
        graduationLevels = result.data!;
        _graduationLevelsCache = graduationLevels;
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
          Get.back(result: true);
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

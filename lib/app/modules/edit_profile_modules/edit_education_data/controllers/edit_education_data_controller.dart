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
import '../../shared/lookup_cache.dart';
import '../../shared/profile_editor.dart';

class EditEducationDataController extends GetxController
    with ProfileEditorMixin {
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
  bool facultiesFailed = false;

  LookupResponseModel? selectedUniversity;
  LookupResponseModel? selectedFaculty;
  LookupResponseModel? selectedLastDegree;
  LookupResponseModel? selectedGraduationLevel;
  LookupResponseModelList? universities;
  LookupResponseModelList? faculties;
  LookupResponseModelList? lastDegrees;
  LookupResponseModelList? graduationLevels;

  int _facultyRequest = 0;

  /// The university saved in the profile; its saved faculty is restored.
  int? _savedUniversityId;

  @override
  final AuthService authService = Get.find<AuthService>();

  @override
  String get saveButtonId => GetBuilderIDs.educationSaveButton;

  @override
  bool get isLoadingOptions => isLoadingFaculties;

  @override
  Object? get formValues => [
    selectedUniversity?.id,
    selectedFaculty?.id,
    selectedLastDegree?.id,
    selectedGraduationLevel?.id,
    specializationController.text,
    selectedYear?.year,
  ];

  @override
  void onInit() {
    super.onInit();
    initEditor();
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

  /// Match by id (the API returns them); fall back to the name for older
  /// payloads.
  LookupResponseModel? _find(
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

  /// The profile only holds names for the dropdowns, so once the options are
  /// loaded the saved ones are matched by name.
  @override
  Future<bool> loadForm() async {
    _fillFromProfile();
    final loaded = await Future.wait([
      getUniversities(),
      getDegrees(),
      getGraduationLevels(),
    ]);
    if (loaded.contains(false)) return false;
    final education = _education;
    if (education == null) return true;

    selectedUniversity = _find(
      universities,
      education.universityId,
      education.university,
    );
    selectedLastDegree = _find(
      lastDegrees,
      education.degreeId,
      education.degree,
    );
    selectedGraduationLevel = _find(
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
    _savedUniversityId = universityId;
    if (universityId != null) await getFaculties(universityId);
    return true;
  }

  Future<bool> getUniversities() async {
    isLoadingUniversities = true;
    update([GetBuilderIDs.universitySelectButton]);
    try {
      universities = await LookupCache.load(
        'universities',
        authService,
        eductionProvider.getUniversities,
      );
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoadingUniversities = false;
      update([GetBuilderIDs.universitySelectButton]);
    }
  }

  Future<void> getFaculties(int universityId) async {
    final request = ++_facultyRequest;
    // The previous university's faculties must not stay selectable.
    faculties = null;
    selectedFaculty = null;
    facultiesFailed = false;
    isLoadingFaculties = true;
    update([GetBuilderIDs.facultySelectButton, saveButtonId]);
    try {
      final result = await eductionProvider.getFaculties(universityId);
      // A later selection has replaced this one.
      if (request != _facultyRequest) return;
      if (result.data == null) {
        facultiesFailed = true;
      } else {
        faculties = result.data!;
        if (universityId == _savedUniversityId) {
          selectedFaculty = _find(
            faculties,
            _education?.facultyId,
            _education?.faculty,
          );
        }
      }
    } catch (e) {
      log(e.toString());
      if (request == _facultyRequest) facultiesFailed = true;
    } finally {
      if (request == _facultyRequest && !isClosed) {
        isLoadingFaculties = false;
        update([GetBuilderIDs.facultySelectButton, saveButtonId]);
      }
    }
  }

  void retryFaculties() {
    final id = selectedUniversity?.id;
    if (id != null) getFaculties(id);
  }

  Future<bool> getDegrees() async {
    isLoadingDegrees = true;
    update([GetBuilderIDs.lastDegreeSelectButton]);
    try {
      lastDegrees = await LookupCache.load(
        'degrees',
        authService,
        eductionProvider.getDegrees,
      );
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoadingDegrees = false;
      update([GetBuilderIDs.lastDegreeSelectButton]);
    }
  }

  Future<bool> getGraduationLevels() async {
    isLoadingGraduationLevels = true;
    update([GetBuilderIDs.graduationLevelSelectButton]);
    try {
      graduationLevels = await LookupCache.load(
        'graduationLevels',
        authService,
        eductionProvider.getGraduationLevels,
      );
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoadingGraduationLevels = false;
      update([GetBuilderIDs.graduationLevelSelectButton]);
    }
  }

  void onSelectUniversity(LookupResponseModel? value) {
    final unchanged = value?.id == selectedUniversity?.id && faculties != null;
    selectedUniversity = value;
    update([GetBuilderIDs.universitySelectButton]);
    if (!unchanged && value?.id != null) getFaculties(value!.id!);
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

  Future<void> onTapSave() async {
    // The form does not exist while loading.
    if (!canSave) return;
    if (!formKey.currentState!.validate() || !checkRequiredFieldsIfFilled()) {
      return;
    }
    await runSave(
      () => eductionProvider.updateEducationDetails(
        educationModel: EducationRequestModel(
          university: selectedUniversity?.id,
          faculty: selectedFaculty?.id,
          degree: selectedLastDegree?.id,
          specification: specializationController.text,
          graduationYear: selectedYear?.year,
          graduationLevel: selectedGraduationLevel?.id,
        ),
      ),
    );
  }
}

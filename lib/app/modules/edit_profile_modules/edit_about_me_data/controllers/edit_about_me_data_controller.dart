import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/models/doctor_request_model.dart';
import 'package:job_finder/app/data/models/doctor_response_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';

import '../../../../core/enums/gender.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/date_formatter.dart';
import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/utliz/upload_files_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/dialogs/multi_select_dialog.dart';
import '../../shared/lookup_cache.dart';
import '../../shared/profile_editor.dart';

class EditAboutMeDataController extends GetxController
    with ProfileEditorMixin {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  LookupResponseModel? selectedNationality;
  LookupResponseModel? selectedCity;
  LookupResponseModel? selectedWorkArea;
  List<String> selectedLanguages = [];
  LookupResponseModelList? nationalities;
  LookupResponseModelList? cities;
  LookupResponseModelList? workAreas;
  TextEditingController idNumberController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  TextEditingController yearsOfExperienceController = TextEditingController();
  FocusNode idNumberFocusNode = FocusNode();
  FocusNode phoneNumberFocusNode = FocusNode();
  FocusNode dateOfBirthFocusNode = FocusNode();
  FocusNode yearsOfExperienceFocusNode = FocusNode();
  DateTime? selectedBirthDate;
  Gender selectedGender = Gender.Male;
  PlatformFile? profilePhoto;
  bool isLoadingNationalities = false;
  bool isLoadingCities = false;
  bool isLoadingWorkAreas = false;
  bool workAreasFailed = false;
  ProfileProvider profileProvider = Get.find<ProfileProvider>();
  @override
  final AuthService authService = Get.find<AuthService>();

  int _workAreaRequest = 0;
  File? _restoredPhoto;

  /// The saved picture when it could not be shown; it is sent back unchanged.
  String? _unreadablePicture;

  @override
  String get saveButtonId => GetBuilderIDs.profileSaveButton;

  @override
  bool get isLoadingOptions => isLoadingWorkAreas;

  @override
  Object? get formValues => [
    selectedNationality?.id,
    selectedCity?.id,
    selectedWorkArea?.id,
    selectedLanguages,
    idNumberController.text,
    phoneNumberController.text,
    yearsOfExperienceController.text,
    selectedBirthDate?.toIso8601String(),
    selectedGender.name,
    profilePhoto?.path,
  ];

  @override
  void onInit() {
    super.onInit();
    initEditor();
  }

  @override
  Future<bool> loadForm() async {
    // 1) Everything that is already known fills in synchronously.
    final model = authService.profileDetailsModel?.doctor;
    if (model != null) _fillBasicFields(model);
    // 2) Dropdown options come in (cached after the first time).
    final loaded = await Future.wait([getNationalities(), getCities()]);
    if (loaded.contains(false)) return false;
    if (model == null) return true;
    await _selectLookups(model);
    // 3) The photo is decoded last: it is the slowest part.
    await _restorePhoto(model);
    return true;
  }

  void _fillBasicFields(DoctorResponseModel model) {
    idNumberController.text = model.idNumber ?? "";
    phoneNumberController.text = model.phoneNumber ?? "";
    yearsOfExperienceController.text =
        model.yearsOfExperience?.toString() ?? "";
    dateOfBirthController.text = DateFormatter.formatStringDateLong(
      stringDate: model.dateOfBirth ?? "",
    );
    selectedBirthDate = model.dateOfBirth != null
        ? DateTime.tryParse(model.dateOfBirth!)
        : null;
    selectedGender = _parseGender(model.gender);
    selectedLanguages = List.of(model.languages);
    update([
      GetBuilderIDs.genderSelectButton,
      GetBuilderIDs.languageSelectButton,
    ]);
  }

  Future<void> _selectLookups(DoctorResponseModel model) async {
    selectedNationality = nationalities?.data?.firstWhereOrNull(
      (n) => n.id == model.nationalityId,
    );
    selectedCity = cities?.data?.firstWhereOrNull((c) => c.id == model.cityId);
    update([
      GetBuilderIDs.nationalitySelectButton,
      GetBuilderIDs.citySelectButton,
    ]);
    // Work areas depend on the city, so load them before restoring the saved
    // preferred work area.
    final cityId = selectedCity?.id;
    if (cityId != null) await getWorkAreas(cityId);
  }

  Future<void> _restorePhoto(DoctorResponseModel model) async {
    final picture = model.profilePicture;
    if (picture == null || picture.isEmpty) return;
    try {
      final file = await UploadFilesUtils.base64ToFile(picture);
      if (file == null) {
        _unreadablePicture = picture;
        return;
      }
      if (isClosed) {
        await UploadFilesUtils.deleteTempFile(file);
        return;
      }
      _restoredPhoto = file;
      profilePhoto = PlatformFile(
        name: file.uri.pathSegments.last,
        path: file.path,
        size: await file.length(),
      );
      update([GetBuilderIDs.profilePhotoUpload]);
    } catch (e) {
      log(e.toString());
    }
  }

  /// The API returns the gender as text ("Male"/"Female"); older payloads used
  /// 1/2. Anything unknown falls back to male.
  Gender _parseGender(String? value) {
    final v = value?.trim().toLowerCase();
    return (v == 'female' || v == '2') ? Gender.Female : Gender.Male;
  }

  Future<bool> getNationalities() async {
    isLoadingNationalities = true;
    update([GetBuilderIDs.nationalitySelectButton]);
    try {
      nationalities = await LookupCache.load(
        'nationalities',
        authService,
        profileProvider.getNationalities,
      );
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoadingNationalities = false;
      update([GetBuilderIDs.nationalitySelectButton]);
    }
  }

  Future<bool> getCities() async {
    isLoadingCities = true;
    update([GetBuilderIDs.citySelectButton]);
    try {
      cities = await LookupCache.load(
        'cities',
        authService,
        profileProvider.getCities,
      );
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoadingCities = false;
      update([GetBuilderIDs.citySelectButton]);
    }
  }

  Future<void> getWorkAreas(int cityId) async {
    final request = ++_workAreaRequest;
    // The previous city's areas must not stay selectable.
    workAreas = null;
    selectedWorkArea = null;
    workAreasFailed = false;
    isLoadingWorkAreas = true;
    update([GetBuilderIDs.workAreaSelectButton, saveButtonId]);
    try {
      final result = await profileProvider.getAreas(cityId);
      // A later selection has replaced this one.
      if (request != _workAreaRequest) return;
      if (result.data == null) {
        workAreasFailed = true;
      } else {
        workAreas = result.data!;
        final saved = authService.profileDetailsModel?.doctor;
        if (cityId == saved?.cityId) {
          selectedWorkArea = workAreas?.data?.firstWhereOrNull(
            (a) => a.id == saved?.preferredWorkAreaId,
          );
        }
      }
    } catch (e) {
      log(e.toString());
      if (request == _workAreaRequest) workAreasFailed = true;
    } finally {
      if (request == _workAreaRequest && !isClosed) {
        isLoadingWorkAreas = false;
        update([GetBuilderIDs.workAreaSelectButton, saveButtonId]);
      }
    }
  }

  void retryWorkAreas() {
    final id = selectedCity?.id;
    if (id != null) getWorkAreas(id);
  }

  void onSelectNationality(LookupResponseModel? value) {
    selectedNationality = value;
    update([GetBuilderIDs.nationalitySelectButton]);
  }

  void onSelectCity(LookupResponseModel? value) {
    final unchanged = value?.id == selectedCity?.id && workAreas != null;
    selectedCity = value;
    update([GetBuilderIDs.citySelectButton]);
    if (!unchanged && value?.id != null) getWorkAreas(value!.id!);
  }

  void onSelectWorkArea(LookupResponseModel? value) {
    selectedWorkArea = value;
    update([GetBuilderIDs.workAreaSelectButton]);
  }

  void onSelectLanguages(List<String> values) {
    selectedLanguages = values;
    update([GetBuilderIDs.languageSelectButton]);
  }

  Future<void> pickProfilePhoto() async {
    try {
      profilePhoto = (await UploadFilesUtils.uploadFile(isImage: true))?.first;
      if (profilePhoto == null) return;
      if (await (UploadFilesUtils.platformFileToBase64DataUrl(profilePhoto!)) ==
          null) {
        showCustomSnackBar(title: LocalKeys.kPleaseUploadAnotherFile.tr);
        profilePhoto = null;
      }
      update([GetBuilderIDs.profilePhotoUpload]);
    } catch (e) {
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    }
  }

  void deleteProfilePhoto() {
    profilePhoto = null;
    update([GetBuilderIDs.profilePhotoUpload]);
  }

  void pickBirthDate() {
    dateOfBirthFocusNode.unfocus();
    PickDateUtil.pickDate(
      firstDate: DateTime(DateTime.now().year - 100),
      lastDate: DateTime.now(),
      initialDate: selectedBirthDate,
      resultCallBack: (date) {
        selectedBirthDate = date;
        dateOfBirthController.text = DateFormatter.formatStringDateLong(
          date: date,
        );
      },
      context: Get.context!,
    );
  }

  void onSelectGender(Gender? value) {
    selectedGender = value ?? Gender.Male;
    update([GetBuilderIDs.genderSelectButton]);
  }

  void openMultiSelectDialog<T>({
    required List<T> items,
    required List<T> selectedValues,
    required String Function(T) itemLabel,
    required Function(List<T>) onChanged,
    String? title,
  }) {
    Get.dialog(
      MultiSelectDialog<T>(
        items: items,
        selectedValues: selectedValues,
        itemLabel: itemLabel,
        onSubmit: onChanged,
        title: title,
      ),
    );
  }

  @override
  void onClose() {
    UploadFilesUtils.deleteTempFile(_restoredPhoto);
    idNumberController.dispose();
    phoneNumberController.dispose();
    dateOfBirthController.dispose();
    yearsOfExperienceController.dispose();
    idNumberFocusNode.dispose();
    phoneNumberFocusNode.dispose();
    dateOfBirthFocusNode.dispose();
    yearsOfExperienceFocusNode.dispose();
    super.onClose();
  }

  bool checkRequiredFieldsIfFilled() {
    if (selectedCity == null ||
        selectedWorkArea == null ||
        selectedNationality == null ||
        selectedBirthDate == null) {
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
    await runSave(() async {
      final String? profilePictureBase = (profilePhoto == null)
          ? _unreadablePicture
          : await UploadFilesUtils.platformFileToBase64DataUrl(profilePhoto!);

      return profileProvider.updateDoctorDetails(
        doctorRequestModel: DoctorRequestModel(
          city: selectedCity?.id.toString(),
          preferredWorkArea: selectedWorkArea?.id.toString(),
          nationality: selectedNationality?.id,
          gender: selectedGender == Gender.Male ? 1 : 2,
          idNumber: idNumberController.text,
          phoneNumber: phoneNumberController.text,
          profilePicture: profilePictureBase,
          dateOfBirth: DateFormatter.formatDate(selectedBirthDate!),
          languages: selectedLanguages,
          userName: authService.userName,
          yearsOfExperience: int.tryParse(
            yearsOfExperienceController.text.trim(),
          ),
        ),
      );
    });
  }
}

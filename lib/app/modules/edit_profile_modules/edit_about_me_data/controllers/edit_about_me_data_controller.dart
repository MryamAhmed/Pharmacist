import 'dart:developer';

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

class EditAboutMeDataController extends GetxController {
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
  bool isSaveLoading = false;
  bool isInitializing = true;
  bool isLoadingNationalities = false;
  bool isLoadingCities = false;
  bool isLoadingWorkAreas = false;
  ProfileProvider profileProvider = Get.find<ProfileProvider>();
  final AuthService authService = Get.find<AuthService>();

  @override
  void onInit() {
    super.onInit();
    _initData();
  }

  // Lookup lists rarely change: keep them in memory so reopening the screen
  // doesn't wait on the network again.
  static LookupResponseModelList? _nationalitiesCache;
  static LookupResponseModelList? _citiesCache;

  Future<void> _initData() async {
    try {
      // 1) Everything that is already known fills in synchronously.
      final model = authService.profileDetailsModel?.doctor;
      if (model != null) _fillBasicFields(model);
      // 2) Dropdown options come in (cached after the first time).
      await Future.wait([getNationalities(), getCities()]);
      if (model == null) return;
      await _selectLookups(model);
      // 3) The photo is decoded last: it is the slowest part.
      await _restorePhoto(model);
    } catch (e) {
      log(e.toString());
    } finally {
      isInitializing = false;
      update([GetBuilderIDs.editScreenInit]);
    }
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
    if (cityId != null) {
      await getWorkAreas(cityId);
      selectedWorkArea = workAreas?.data?.firstWhereOrNull(
        (a) => a.id == model.preferredWorkAreaId,
      );
      update([GetBuilderIDs.workAreaSelectButton]);
    }
  }

  Future<void> _restorePhoto(DoctorResponseModel model) async {
    final picture = model.profilePicture;
    if (picture == null || picture.isEmpty) return;
    try {
      final file = await UploadFilesUtils.base64ToFile(picture);
      profilePhoto = PlatformFile(
        name: file.path.split('/').last,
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

  Future<void> getNationalities() async {
    if (_nationalitiesCache != null) {
      nationalities = _nationalitiesCache;
      return;
    }
    isLoadingNationalities = true;
    update([GetBuilderIDs.nationalitySelectButton]);
    try {
      final result = await profileProvider.getNationalities();
      if (result.data != null) {
        nationalities = result.data!;
        _nationalitiesCache = nationalities;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingNationalities = false;
      update([GetBuilderIDs.nationalitySelectButton]);
    }
  }

  Future<void> getCities() async {
    if (_citiesCache != null) {
      cities = _citiesCache;
      return;
    }
    isLoadingCities = true;
    update([GetBuilderIDs.citySelectButton]);
    try {
      final result = await profileProvider.getCities();
      if (result.data != null) {
        cities = result.data!;
        _citiesCache = cities;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingCities = false;
      update([GetBuilderIDs.citySelectButton]);
    }
  }

  Future<void> getWorkAreas(int cityId) async {
    selectedWorkArea = null;
    isLoadingWorkAreas = true;
    update([GetBuilderIDs.workAreaSelectButton]);
    try {
      final result = await profileProvider.getAreas(cityId);
      if (result.data != null) {
        workAreas = result.data!;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingWorkAreas = false;
      update([GetBuilderIDs.workAreaSelectButton]);
    }
  }

  void onSelectNationality(LookupResponseModel? value) {
    selectedNationality = value;
    update([GetBuilderIDs.nationalitySelectButton]);
  }

  void onSelectCity(LookupResponseModel? value) {
    selectedCity = value;
    update([GetBuilderIDs.citySelectButton]);
    if (selectedCity?.id != null) getWorkAreas(selectedCity!.id!);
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

  void onTapSave() async {
    if (isSaveLoading) return;
    if (formKey.currentState!.validate() && checkRequiredFieldsIfFilled()) {
      try {
        isSaveLoading = true;
        update([GetBuilderIDs.profileSaveButton]);
        final String? profilePictureBase = (profilePhoto == null)
            ? null
            : await UploadFilesUtils.platformFileToBase64DataUrl(profilePhoto!);

        final result = await profileProvider.updateDoctorDetails(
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
        if (result.success) {
          Get.back(result: true);
        }
        showCustomSnackBar(title: result.message, isError: !result.success);
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong);
      } finally {
        isSaveLoading = false;
        update([GetBuilderIDs.profileSaveButton]);
      }
    }
  }
}

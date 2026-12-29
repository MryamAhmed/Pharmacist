import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/enums/gender.dart';
import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/utliz/date_formatter.dart';
import '../../../core/utliz/pick_date_util.dart';
import '../../../core/utliz/upload_files_util.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/dialogs/multi_select_dialog.dart';
import '../../../data/models/doctor_request_model.dart';
import '../../../data/models/lookup_response_model.dart';
import '../../../data/providers/profile_provider.dart';
import '../../../data/services/auth_service.dart';

class ProfileDetailsController extends GetxController {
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
  bool isLoadingNationalities = false;
  bool isLoadingCities = false;
  bool isLoadingWorkAreas = false;
  bool nationalitiesFailed = false;
  bool citiesFailed = false;
  bool workAreasFailed = false;
  int _workAreasRequest = 0;
  ProfileProvider profileProvider = Get.find<ProfileProvider>();
  final AuthService authService = Get.find<AuthService>();

  @override
  void onInit() {
    super.onInit();
    getNationalities();
    getCities();
  }

  Future<void> getNationalities() async {
    isLoadingNationalities = true;
    nationalitiesFailed = false;
    update([GetBuilderIDs.nationalitySelectButton]);
    try {
      final result = await profileProvider.getNationalities();
      if (result.data != null) {
        nationalities = result.data!;
      } else {
        nationalitiesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      nationalitiesFailed = true;
    } finally {
      isLoadingNationalities = false;
      update([GetBuilderIDs.nationalitySelectButton]);
    }
  }

  Future<void> getCities() async {
    isLoadingCities = true;
    citiesFailed = false;
    update([GetBuilderIDs.citySelectButton]);
    try {
      final result = await profileProvider.getCities();
      if (result.data != null) {
        cities = result.data!;
      } else {
        citiesFailed = true;
      }
    } catch (e) {
      log(e.toString());
      citiesFailed = true;
    } finally {
      isLoadingCities = false;
      update([GetBuilderIDs.citySelectButton]);
    }
  }

  Future<void> getWorkAreas(int cityId) async {
    final request = ++_workAreasRequest;
    selectedWorkArea = null;
    workAreas = null;
    isLoadingWorkAreas = true;
    workAreasFailed = false;
    update([GetBuilderIDs.workAreaSelectButton]);
    try {
      final result = await profileProvider.getAreas(cityId);
      // Another city was picked while this one was loading.
      if (request != _workAreasRequest) return;
      if (result.data != null) {
        workAreas = result.data!;
      } else {
        workAreasFailed = true;
      }
    } catch (e) {
      log(e.toString());
      if (request != _workAreasRequest) return;
      workAreasFailed = true;
    }
    isLoadingWorkAreas = false;
    update([GetBuilderIDs.workAreaSelectButton]);
  }

  void onSelectNationality(LookupResponseModel? value) {
    selectedNationality = value;
    update([GetBuilderIDs.nationalitySelectButton]);
  }

  void onSelectCity(LookupResponseModel? value) {
    if (value?.id == selectedCity?.id) return;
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

  Future<bool> onTapSave() async {
    if (isSaveLoading) return false;
    // Saving now would send empty values for lists that never arrived.
    if (nationalitiesFailed || citiesFailed || workAreasFailed) {
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
      return false;
    }
    if (isLoadingNationalities || isLoadingCities || isLoadingWorkAreas) {
      return false;
    }
    try {
      isSaveLoading = true;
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
}

import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/utliz/upload_files_util.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';

import '../../../../core/enums/image_types.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/route_parameters.dart';
import '../../../../data/models/profile_model.dart';
import '../../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  final AuthProvider authProvider = Get.find<AuthProvider>();
  final AuthService authService = Get.find<AuthService>();
  ProfileModel? doctorProfileModel;
  bool isLoading = false;
  File? profilePhoto;
  @override
  void onInit() {
    super.onInit();
    getProfileData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getProfileData() async {
    isLoading = true;
    update([GetBuilderIDs.profileView]);
    try {
      final result = await authProvider.getUserData();
      if (result.success) {
        doctorProfileModel = result.data;
        getProfileImage();
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: e.toString());
    } finally {
      isLoading = false;
      update([GetBuilderIDs.profileView]);
    }
  }

  void onTapEditAboutMe() {
    Get.toNamed(Routes.EDIT_ABOUT_ME_DATA)?.then((value) {
      getProfileData();
    });
  }

  void onTapEditEducation() {
    Get.toNamed(Routes.EDIT_EDUCATION_DATA)?.then((value) {
      getProfileData();
    });
  }

  void onTapEditExperience() {
    Get.toNamed(Routes.EDIT_WORK_EXPERIENCE_DATA)?.then((value) {
      getProfileData();
    });
  }

  void navigateToSettings() {
    Get.toNamed(Routes.SETTINGS);
  }

  void onTapEditCertificates() {
    Get.toNamed(Routes.EDIT_CERTIFICATES)?.then((value) {
      getProfileData();
    });
  }

  void onTapEditSkills() {
    Get.toNamed(Routes.EDIT_SKILLS)?.then((value) {
      getProfileData();
    });
  }

  void getProfileImage() async {
    if (doctorProfileModel?.doctor?.profilePicture == null) return;
    profilePhoto = await UploadFilesUtils.base64ToFile(
      doctorProfileModel!.doctor!.profilePicture!,
    );
    update([GetBuilderIDs.profilePhoto]);
  }

  void onTapProfilePhoto() {
    if (profilePhoto?.path == null) return;
    Get.toNamed(
      Routes.PREVIEW_IMAGE,
      arguments: {
        RouteParameters.imageUrl: profilePhoto?.path,
        RouteParameters.imageType: ImageTypes.file,
      },
    );
  }
}

import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/upload_files_util.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/enums/image_types.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/values/localization/route_parameters.dart';
import '../../../../data/models/profile_model.dart';
import '../../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  final AuthService authService = Get.find<AuthService>();
  bool isLoading = false;
  File? profilePhoto;
  String? _loadedPhotoSource;

  /// Single source of truth shared with Home (profile completion %).
  ProfileModel? get doctorProfileModel => authService.profileDetailsModel;

  @override
  void onInit() {
    super.onInit();
    if (doctorProfileModel != null) {
      // Already loaded at app start / by Home: no request, no loader.
      getProfileImage();
      // Out of date after a failed refresh: try again.
      if (authService.profileLoadFailed) getProfileData();
    } else {
      getProfileData();
    }
  }

  /// Reloads the profile from the API. The full-screen loader is only shown
  /// when there is nothing to display yet; later refreshes update in place.
  Future<void> getProfileData() async {
    final bool showLoader = doctorProfileModel == null;
    if (showLoader) {
      isLoading = true;
      update([GetBuilderIDs.profileView]);
    }
    try {
      await authService.getProfileData();
      getProfileImage();
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading = false;
      update([GetBuilderIDs.profileView]);
    }
  }

  /// Opens an edit screen and refreshes the profile only if it reports a
  /// successful save (`Get.back(result: true)`), not on every return.
  Future<void> _openEditScreen(String route) async {
    final result = await Get.toNamed(route);
    if (result == true) await getProfileData();
  }

  void onTapEditAboutMe() => _openEditScreen(Routes.EDIT_ABOUT_ME_DATA);

  void onTapEditEducation() => _openEditScreen(Routes.EDIT_EDUCATION_DATA);

  void onTapEditExperience() =>
      _openEditScreen(Routes.EDIT_WORK_EXPERIENCE_DATA);

  void onTapEditCertificates() => _openEditScreen(Routes.EDIT_CERTIFICATES);

  void onTapEditSkills() => _openEditScreen(Routes.EDIT_SKILLS);

  void navigateToSettings() {
    Get.toNamed(Routes.SETTINGS);
  }

  Future<void> getProfileImage() async {
    final String? source = doctorProfileModel?.doctor?.profilePicture;
    if (source == null || source.isEmpty) {
      _loadedPhotoSource = null;
      _showPhoto(null);
      return;
    }
    // Decoding the base64 picture is costly: skip when it did not change.
    if (source == _loadedPhotoSource) return;
    _loadedPhotoSource = source;
    final file = await UploadFilesUtils.base64ToFile(source);
    // The picture changed again, or the screen is gone, while decoding.
    if (isClosed || source != _loadedPhotoSource) {
      await UploadFilesUtils.deleteTempFile(file);
      return;
    }
    _showPhoto(file);
  }

  void _showPhoto(File? file) {
    if (file == null && profilePhoto == null) return;
    final previous = profilePhoto;
    profilePhoto = file;
    update([GetBuilderIDs.profilePhoto]);
    UploadFilesUtils.deleteTempFile(previous);
  }

  @override
  void onClose() {
    UploadFilesUtils.deleteTempFile(profilePhoto);
    super.onClose();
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

  /// Shares a text summary of the profile through the system share sheet.
  Future<void> onTapShare() async {
    final profile = doctorProfileModel;
    final doctor = profile?.doctor;
    final lines = <String>[
      authService.userName ?? doctor?.userName ?? '',
      [doctor?.city, doctor?.nationality]
          .where((e) => e != null && e.isNotEmpty)
          .join(', '),
      if (doctor?.yearsOfExperience != null)
        '${LocalKeys.kYearsOfExperience.tr}: ${doctor!.yearsOfExperience}',
      if (profile?.education?.faculty != null)
        '${LocalKeys.kEducation.tr}: ${profile!.education!.faculty}'
            '${profile.education!.university != null ? ' - ${profile.education!.university}' : ''}',
      if (profile?.skills?.isNotEmpty ?? false)
        '${LocalKeys.kSkills.tr}: '
            '${profile!.skills!.map((e) => e.keyword).whereType<String>().join(', ')}',
    ].where((e) => e.trim().isNotEmpty).toList();
    if (lines.isEmpty) return;
    try {
      await SharePlus.instance.share(ShareParams(text: lines.join('\n')));
    } catch (e) {
      log(e.toString());
    }
  }
}

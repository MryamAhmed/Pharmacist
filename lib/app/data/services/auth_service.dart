import 'dart:async';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/data/models/login_data_model.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/services/reminder_notification_service.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/localization/get_builder_ids.dart';
import '../../routes/app_pages.dart';
import '../../routes/go_to_login.dart';
import '../models/register_data_model.dart';
import '../providers/auth_provider.dart';

class AuthService extends GetxController {
  final AuthProvider userAuthProvider = Get.find<AuthProvider>();
  final SecureStorageService secureStorageService =
      Get.find<SecureStorageService>();
  LoginData? loginData;
  ProfileModel? profileDetailsModel;
  String? userName;

  /// True when the last profile request failed, so [profileDetailsModel] is
  /// missing or out of date and must not be edited and saved back.
  bool profileLoadFailed = false;

  bool get canEditProfile => profileDetailsModel != null && !profileLoadFailed;
  @override
  void onInit() {
    super.onInit();
  }

  Future<void> onInitApp() async {
    if (await userIsLoggedIn()) {
      await getProfileData();
      // A 401 has already logged the user out. Any other failure keeps the
      // session, and the screens offer a retry.
      if (await userIsLoggedIn()) Get.offAllNamed(Routes.APP_NAVIGATION);
    } else {
      await logout();
    }
  }

  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = true,
  }) async {
    try {
      final result = await userAuthProvider.login(
        email: email,
        password: password,
      );
      if (result.data != null) {
        await loginRegisterOnSuccess(result.data!, rememberMe: rememberMe);
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    }
  }

  Future<void> register({
    required RegisterDataModel registerData,
    bool rememberMe = true,
  }) async {
    try {
      final result = await userAuthProvider.register(
        registerData: registerData,
      );
      if (result.data != null) {
        await loginRegisterOnSuccess(
          result.data!,
          showCompleteData: true,
          rememberMe: rememberMe,
        );
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    }
  }

  Future<void> loginRegisterOnSuccess(
    LoginData user, {
    bool showCompleteData = false,
    bool rememberMe = true,
  }) async {
    loginData = user;
    if (loginData?.username != null) updateUserName(loginData!.username!);
    if (loginData?.token != null) {
      await secureStorageService.setJWTAccessTokenToSecureStorage(
        jwtAccessToken: loginData!.token!,
        persist: rememberMe,
      );
    }
    // Not awaited: asking for permissions must not hold back the next screen.
    unawaited(_reminders?.resume());
    Get.offAllNamed(
      showCompleteData ? Routes.COMPLETE_USER_DATE : Routes.APP_NAVIGATION,
    );
  }

  Future<void> logout() async {
    await secureStorageService.deleteJWTAccessTokenFromSecureStorage();
    clearProfileData();
    await _reminders?.pause();
    goToLogin();
  }

  ReminderNotificationService? get _reminders =>
      Get.isRegistered<ReminderNotificationService>()
      ? Get.find<ReminderNotificationService>()
      : null;

  void clearProfileData() {
    loginData = null;
    profileDetailsModel = null;
    userName = null;
    profileLoadFailed = false;
  }

  Future<bool> userIsLoggedIn() async {
    final String? accessToken = await secureStorageService
        .getJWTAccessTokenFromSecureStorage();
    return (accessToken != null && accessToken.trim().isNotEmpty);
  }

  void updateUserName(String userName) {
    this.userName = userName;
    update([GetBuilderIDs.authService]);
  }

  /// Returns false when the profile could not be loaded.
  Future<bool> getProfileData() async {
    var loaded = false;
    try {
      final result = await userAuthProvider.getUserData();
      if (result.data != null) {
        profileDetailsModel = result.data!;
        loaded = true;
        if (profileDetailsModel!.doctor?.userName != null) {
          updateUserName(profileDetailsModel!.doctor!.userName!);
        }
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    }
    profileLoadFailed = !loaded;
    update([GetBuilderIDs.profileCompletion]);
    return loaded;
  }
}

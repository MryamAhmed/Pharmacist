import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/data/models/login_data_model.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/localization/get_builder_ids.dart';
import '../../routes/app_pages.dart';
import '../models/register_data_model.dart';
import '../providers/auth_provider.dart';

class AuthService extends GetxController {
  final AuthProvider userAuthProvider = Get.find<AuthProvider>();
  final SecureStorageService secureStorageService =
      Get.find<SecureStorageService>();
  LoginData? loginData;
  ProfileModel? profileDetailsModel;
  String? userName;
  @override
  void onInit() {
    super.onInit();
  }

  Future<void> onInitApp() async {
    if (await userIsLoggedIn()) {
      await getProfileData();
      if (profileDetailsModel != null) {
        Get.offAllNamed(Routes.APP_NAVIGATION);
      } else {
        await logout();
      }
    } else {
      await logout();
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      final result = await userAuthProvider.login(
        email: email,
        password: password,
      );
      if (result.data != null) {
        await loginRegisterOnSuccess(result.data!);
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      }
    }
  }

  Future<void> register({required RegisterDataModel registerData}) async {
    try {
      final result = await userAuthProvider.register(
        registerData: registerData,
      );
      if (result.data != null) {
        await loginRegisterOnSuccess(result.data!, showCompleteData: true);
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      }
    }
  }

  Future<void> loginRegisterOnSuccess(
    LoginData user, {
    bool showCompleteData = false,
  }) async {
    loginData = user;
    if (loginData?.username != null) updateUserName(loginData!.username!);
    if (loginData?.token != null) {
      await secureStorageService.setJWTAccessTokenToSecureStorage(
        jwtAccessToken: loginData!.token!,
      );
    }
    Get.offAllNamed(
      showCompleteData ? Routes.COMPLETE_USER_DATE : Routes.APP_NAVIGATION,
    );
  }

  Future<void> logout() async {
    await secureStorageService.deleteJWTAccessTokenFromSecureStorage();
    clearProfileData();
    if (Get.currentRoute != Routes.LOGIN) Get.offAllNamed(Routes.LOGIN);
  }

  void clearProfileData() {
    loginData = null;
    profileDetailsModel = null;
    userName = null;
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

  Future<void> getProfileData() async {
    try {
      final result = await userAuthProvider.getUserData();
      if (result.data != null) {
        profileDetailsModel = result.data!;
        if (profileDetailsModel!.doctor?.userName != null) {
          updateUserName(profileDetailsModel!.doctor!.userName!);
        }
        update([GetBuilderIDs.profileCompletion]);
      } else {
        showCustomSnackBar(title: result.message);
      }
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      }
    }
  }
}

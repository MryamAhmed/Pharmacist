import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/services/auth_service.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  bool rememberMe = true;
  bool isLoading = false;
  final AuthService authService = Get.find<AuthService>();
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }

  void onChangeRememberMe(bool? value) {
    rememberMe = value ?? false;
    update([GetBuilderIDs.loginCheckBox]);
  }

  void submit() {
    if (isLoading) return;
    if (formKey.currentState!.validate()) {
      isLoading = true;
      update([GetBuilderIDs.loginButton]);
      authService
          .login(
            email: emailController.text.trim(),
            password: passwordController.text,
            rememberMe: rememberMe,
          )
          .then((value) {
            isLoading = false;
            update([GetBuilderIDs.loginButton]);
          });
    }
  }

  void navigateToForgotPassword() => Get.toNamed(Routes.FORGET_PASSWORD);

  void navigateToSignUp() => Get.toNamed(Routes.REGISTER);
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/providers/forget_password_provider.dart';
import '../../../../routes/go_to_login.dart';
import '../../login/controllers/login_controller.dart';

class ResetPasswordController extends GetxController {
  final ForgetPasswordProvider forgetPasswordProvider =
      Get.find<ForgetPasswordProvider>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();
  bool isLoading = false;
  String? email = Get.arguments;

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
    passwordController.dispose();
    confirmPasswordController.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.onClose();
  }

  void submit() async {
    if (isLoading) return;
    if (formKey.currentState!.validate()) {
      try {
        isLoading = true;
        update([GetBuilderIDs.resetPasswordButton]);
        final result = await forgetPasswordProvider.resetPassword(
          email: email ?? "",
          newPassword: passwordController.text,
        );
        if (result.success) {
          if (Get.isRegistered<LoginController>()) {
            Get.find<LoginController>().passwordController.clear();
          }
          goToLogin();
        }
        showCustomSnackBar(title: result.message, isError: !result.success);
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: ApiException.messageOf(e));
      } finally {
        isLoading = false;
        update([GetBuilderIDs.resetPasswordButton]);
      }
    }
  }
}

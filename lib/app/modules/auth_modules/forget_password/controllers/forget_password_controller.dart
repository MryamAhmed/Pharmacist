import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/providers/forget_password_provider.dart';
import '../../../../routes/app_pages.dart';

class ForgetPasswordController extends GetxController {
  final ForgetPasswordProvider forgetPasswordProvider =
      Get.find<ForgetPasswordProvider>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  bool isLoading = false;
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
    emailFocusNode.dispose();
    super.onClose();
  }

  void submit() async {
    if (isLoading) return;
    if (formKey.currentState!.validate()) {
      try {
        isLoading = true;
        update([GetBuilderIDs.forgetPasswordButton]);
        final email = emailController.text.trim();
        final result = await forgetPasswordProvider.forgotPassword(
          email: email,
        );
        if (result.success) {
          Get.toNamed(Routes.CONFIRM_OTP, arguments: email);
        } else {
          showCustomSnackBar(title: result.message);
        }
      } catch (e) {
        log(e.toString());
        if (e is ApiException) {
          showCustomSnackBar(title: e.message);
        } else {
          showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
        }
      } finally {
        isLoading = false;
        update([GetBuilderIDs.forgetPasswordButton]);
      }
    }
  }
}

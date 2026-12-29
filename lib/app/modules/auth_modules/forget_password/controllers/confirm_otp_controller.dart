import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';

import '../../../../core/exceptions/api_exception.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../data/providers/forget_password_provider.dart';
import '../../../../routes/app_pages.dart';

class ConfirmOtpController extends GetxController {
  final ForgetPasswordProvider forgetPasswordProvider =
      Get.find<ForgetPasswordProvider>();

  final TextEditingController otpController = TextEditingController();

  bool isLoading = false;
  bool isResending = false;
  String? email = Get.arguments;

  int secondsRemaining = 60;
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    secondsRemaining = 60;

    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        update([GetBuilderIDs.otpTimer]);
      } else {
        timer.cancel();
      }
    });
  }

  void submit() async {
    if (isLoading) return;
    if (otpController.text.length < 6) return;
    if (email == null) return;

    isLoading = true;
    update([GetBuilderIDs.verifyButton]);

    try {
      final result = await forgetPasswordProvider.confirmOtp(
        email: email!,
        otp: otpController.text,
      );
      if (result.success) {
        Get.offAllNamed(Routes.RESET_PASSWORD, arguments: email);
      } else {
        showCustomSnackBar(
          title: result.message.isEmpty
              ? LocalKeys.kSomethingWentWrong.tr
              : result.message,
        );
      }
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      } else {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
      }
    }

    isLoading = false;
    update([GetBuilderIDs.verifyButton]);
  }

  void resend() async {
    if (email == null || isResending) return;
    isResending = true;
    try {
      final result = await forgetPasswordProvider.forgotPassword(email: email!);
      if (result.success) {
        startTimer();
      }
      showCustomSnackBar(title: result.message, isError: !result.success);
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message);
      } else {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
      }
    } finally {
      isResending = false;
    }
  }

  @override
  void onClose() {
    timer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}

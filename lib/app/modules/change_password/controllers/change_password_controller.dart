import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/close_route.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../data/providers/auth_provider.dart';

class ChangePasswordController extends GetxController {
  final AuthProvider authProvider = Get.find<AuthProvider>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final FocusNode oldPasswordFocusNode = FocusNode();
  final FocusNode newPasswordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();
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
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    oldPasswordFocusNode.dispose();
    newPasswordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.onClose();
  }

  void submit() async {
    if (isLoading) return;
    if (formKey.currentState!.validate()) {
      try {
        isLoading = true;
        update([GetBuilderIDs.changePasswordButton]);
        final result = await authProvider.changePassword(
          currentPassword: oldPasswordController.text,
          newPassword: newPasswordController.text,
        );
        if (result.success) {
          closeRoute();
        }
        showCustomSnackBar(title: result.message, isError: !result.success);
      } catch (e) {
        log(e.toString());
        showCustomSnackBar(title: ApiException.messageOf(e));
      } finally {
        isLoading = false;
        update([GetBuilderIDs.changePasswordButton]);
      }
    }
  }
}

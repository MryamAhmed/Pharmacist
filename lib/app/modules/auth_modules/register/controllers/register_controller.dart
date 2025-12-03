import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../routes/app_pages.dart';

class RegisterController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  bool rememberMe = false;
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
    super.onClose();
  }

  void onChangeRememberMe(bool? value) {
    rememberMe = value ?? false;
    update([GetBuilderIDs.registerCheckBox]);
  }

  void submit() {
    if (formKey.currentState!.validate()) {}
  }

  void navigateToSignIn() => Get.offNamedUntil(Routes.LOGIN, (route) => false);
}

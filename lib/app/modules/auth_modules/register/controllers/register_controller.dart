import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/register_data_model.dart';
import '../../../../data/services/auth_service.dart';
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
    super.onClose();
  }

  void onChangeRememberMe(bool? value) {
    rememberMe = value ?? false;
    update([GetBuilderIDs.registerCheckBox]);
  }

  void submit() {
    if (isLoading) return;
    if (formKey.currentState!.validate()) {
      isLoading = true;
      update([GetBuilderIDs.registerButton]);
      authService
          .register(
            registerData: RegisterDataModel(
              email: emailController.text,
              fullName: nameController.text,
              password: passwordController.text,
            ),
          )
          .then((value) {
            isLoading = false;
            update([GetBuilderIDs.registerButton]);
          });
    }
  }

  void navigateToSignIn() => Get.offNamedUntil(Routes.LOGIN, (route) => false);
}

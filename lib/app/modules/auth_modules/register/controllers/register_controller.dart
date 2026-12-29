import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/models/register_data_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../routes/app_pages.dart';
import '../../../../routes/go_to_login.dart';

class RegisterController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  bool rememberMe = true;
  bool acceptedTerms = false;
  bool showTermsError = false;
  bool isLoading = false;
  final AuthService authService;

  RegisterController({AuthService? authServiceTest})
    : authService = authServiceTest ?? Get.find<AuthService>();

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
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }

  void onChangeRememberMe(bool? value) {
    rememberMe = value ?? false;
    update([GetBuilderIDs.registerCheckBox]);
  }

  void onChangeAcceptedTerms(bool? value) {
    acceptedTerms = value ?? false;
    if (acceptedTerms) showTermsError = false;
    update([GetBuilderIDs.registerTerms]);
  }

  void submit() {
    if (isLoading) return;
    // Validate the fields first so their errors show with the terms error.
    final bool isFormValid = formKey.currentState!.validate();
    showTermsError = !acceptedTerms;
    update([GetBuilderIDs.registerTerms]);
    if (isFormValid && acceptedTerms) {
      isLoading = true;
      update([GetBuilderIDs.registerButton]);
      authService
          .register(
            registerData: RegisterDataModel(
              email: emailController.text.trim(),
              fullName: nameController.text.trim(),
              password: passwordController.text,
            ),
            rememberMe: rememberMe,
          )
          .then((value) {
            isLoading = false;
            update([GetBuilderIDs.registerButton]);
          });
    }
  }

  void navigateToTerms() => Get.toNamed(Routes.TERMS);

  void navigateToPrivacyPolicy() => Get.toNamed(Routes.PRIVACY_POLICY);

  void navigateToSignIn() => goToLogin();
}

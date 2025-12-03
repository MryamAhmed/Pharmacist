import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/core/widgets/app_textfield.dart';

import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_text.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: AppPadding.p24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              LocalKeys.kNotHaveAccount.tr,
              style: AppTextStyles.englishRegular12,
            ),
            const Gap(6),
            InkWell(
              onTap: controller.navigateToSignUp,
              child: AppText(
                text: LocalKeys.kSignUp.tr,

                style: AppTextStyles.englishRegular12PrimaryColor.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p24),
          child: Center(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    child: AppText(
                      text: LocalKeys.kWelcomeBack.tr,
                      style: AppTextStyles.englishBold30,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Gap(12),
                  AppText(
                    text: LocalKeys.kSignInSubtitle.tr,
                    style: AppTextStyles.englishRegular12LabelBlackColor,
                    noMaxLinesLimit: true,
                    textAlign: TextAlign.center,
                  ),
                  const Gap(24),

                  AppTextField(
                    labelText: LocalKeys.kEmail.tr,
                    hintText: LocalKeys.kEnterYourEmail.tr,
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    focusNode: controller.emailFocusNode,
                    validator: (value) {
                      return StringValidators.validateEmail(value);
                    },
                  ),
                  const Gap(12),
                  AppTextField(
                    labelText: LocalKeys.kPassword.tr,
                    hintText: LocalKeys.kEnterYourPassword.tr,
                    controller: controller.passwordController,
                    isPassword: true,
                    focusNode: controller.passwordFocusNode,
                    validator: (value) {
                      return StringValidators.validatePassword(value);
                    },
                  ),
                  const Gap(16),
                  Row(
                    children: [
                      SizedBox(
                        height: 20.spMin,
                        width: 20.spMin,
                        child: GetBuilder<LoginController>(
                          id: GetBuilderIDs.loginCheckBox,
                          builder: (controller) {
                            return Checkbox(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              value: controller.rememberMe,
                              checkColor: AppColors.primaryColor,
                              fillColor: WidgetStateProperty.all(Colors.white),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,

                              side: WidgetStateBorderSide.resolveWith(
                                (states) => const BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1,
                                ),
                              ),
                              onChanged: (value) {
                                controller.onChangeRememberMe(value);
                              },
                            );
                          },
                        ),
                      ),
                      const Gap(8),
                      AppText(
                        text: LocalKeys.kRememberMe.tr,
                        style: AppTextStyles.englishRegular12,
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {},
                        child: AppText(
                          text: LocalKeys.kForgotPassword.tr,
                          style: AppTextStyles.englishRegular12PrimaryColor,
                        ),
                      ),
                    ],
                  ),
                  const Gap(57),
                  GetBuilder<LoginController>(
                    id: GetBuilderIDs.loginButton,
                    builder: (controller) {
                      return AppButton(
                        text: LocalKeys.kSignIn.tr,
                        onPressed: controller.submit,
                        isLoading: controller.isLoading,
                        backgroundColor: AppColors.primaryColor,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

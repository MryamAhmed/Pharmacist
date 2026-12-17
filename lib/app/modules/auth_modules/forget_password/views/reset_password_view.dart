import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/reset_password_controller.dart';

import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(45.h),
              Align(
                child: AppText(
                  text: LocalKeys.kResetPassword.tr,
                  style: AppTextStyles.englishBold30,
                  textAlign: TextAlign.center,
                ),
              ),
              const Gap(32),
              AppTextField(
                fillColor: AppColors.whiteText,
                labelText: LocalKeys.kNewPassword.tr,
                controller: controller.passwordController,
                isPassword: true,
                focusNode: controller.passwordFocusNode,
                validator: (value) {
                  return StringValidators.validatePassword(value);
                },
              ),
              const Gap(12),
              AppTextField(
                fillColor: AppColors.whiteText,

                labelText: LocalKeys.kConfirmPassword.tr,
                controller: controller.confirmPasswordController,
                isPassword: true,
                focusNode: controller.confirmPasswordFocusNode,
                validator: (value) {
                  return StringValidators.validateConfirmPassword(
                    controller.passwordController.text,
                    value,
                  );
                },
              ),
              const Gap(32),
              GetBuilder<ResetPasswordController>(
                id: GetBuilderIDs.resetPasswordButton,
                builder: (controller) {
                  return AppButton(
                    text: LocalKeys.kResetPassword.tr,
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
    );
  }
}

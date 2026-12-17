import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';

import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../controllers/forget_password_controller.dart';

class ForgetPasswordView extends GetView<ForgetPasswordController> {
  const ForgetPasswordView({Key? key}) : super(key: key);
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
                  text: LocalKeys.kForgotPassword.tr,
                  style: AppTextStyles.englishBold30,
                  textAlign: TextAlign.center,
                ),
              ),
              const Gap(32),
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
              const Gap(32),
              GetBuilder<ForgetPasswordController>(
                id: GetBuilderIDs.forgetPasswordButton,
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

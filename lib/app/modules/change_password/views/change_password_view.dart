import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/helpers/string_validators.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/App_button.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_textfield.dart';
import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      appBarTitle: LocalKeys.kUpdatePassword.tr,
      bottomNavigationBar: GetBuilder<ChangePasswordController>(
        id: GetBuilderIDs.changePasswordButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kSave.tr,
            onPressed: controller.submit,
            isLoading: controller.isLoading,
            backgroundColor: AppColors.primaryColor,
          );
        },
      ),

      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                fillColor: AppColors.whiteText,
                labelText: LocalKeys.kOldPassword.tr,
                controller: controller.oldPasswordController,
                isPassword: true,
                focusNode: controller.oldPasswordFocusNode,
                // The current password may predate today's rules.
                validator: StringValidators.validateEmpty,
              ),
              const Gap(12),
              AppTextField(
                fillColor: AppColors.whiteText,
                labelText: LocalKeys.kNewPassword.tr,
                controller: controller.newPasswordController,
                isPassword: true,
                focusNode: controller.newPasswordFocusNode,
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
                    controller.newPasswordController.text,
                    value,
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

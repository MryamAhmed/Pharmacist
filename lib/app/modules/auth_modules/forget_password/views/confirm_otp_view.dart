import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text.dart';
import '../controllers/confirm_otp_controller.dart';

class ConfirmOtpView extends GetView<ConfirmOtpController> {
  const ConfirmOtpView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(45.h),
            AppText(
              text: LocalKeys.kCodeSent.tr,
              style: AppTextStyles.englishBold30,
              textAlign: TextAlign.center,
            ),
            const Gap(12),
            AppText(
              text: LocalKeys.kResetPasswordOtpMessage.tr,
              style: AppTextStyles.englishRegular12LabelBlackColor,
              textAlign: TextAlign.center,
            ),
            AppText(
              text: controller.email ?? "",
              style: AppTextStyles.englishRegular12,
              textAlign: TextAlign.center,
            ),
            const Gap(32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
              child: Pinput(
                length: 6,
                controller: controller.otpController,
                keyboardType: TextInputType.number,
                onCompleted: (pin) => controller.submit(),

                defaultPinTheme: PinTheme(
                  width: 50.w,
                  height: 55.h,
                  textStyle: AppTextStyles.englishBold16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey),
                  ),
                ),

                focusedPinTheme: PinTheme(
                  width: 50.w,
                  height: 55.h,
                  textStyle: AppTextStyles.englishBold16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.primaryColor),
                  ),
                ),

                submittedPinTheme: PinTheme(
                  width: 50.w,
                  height: 55.h,
                  textStyle: AppTextStyles.englishBold16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.primaryColor.withValues(alpha: 0.1),
                  ),
                ),

                onChanged: (value) {
                  controller.update([GetBuilderIDs.verifyButton]);
                },
              ),
            ),

            const Gap(32),
            GetBuilder<ConfirmOtpController>(
              id: GetBuilderIDs.verifyButton,
              builder: (controller) {
                return AppButton(
                  text: LocalKeys.kVerify.tr,
                  onPressed: controller.submit,
                  isLoading: controller.isLoading,
                  isDisabled: controller.otpController.text.length < 6,
                  backgroundColor: AppColors.primaryColor,
                );
              },
            ),

            const Gap(24),
            GetBuilder<ConfirmOtpController>(
              id: GetBuilderIDs.otpTimer,
              builder: (controller) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      LocalKeys.kDidNotReceiveEmail.tr,
                      style: AppTextStyles.englishRegular12,
                    ),
                    const Gap(6),

                    controller.secondsRemaining > 0
                        ? AppText(
                            text:
                                "00:${controller.secondsRemaining.toString().padLeft(2, '0')}",
                            style: AppTextStyles.englishRegular12,
                          )
                        : InkWell(
                            onTap: controller.resend,
                            child: AppText(
                              text: LocalKeys.kResend.tr,
                              style: AppTextStyles
                                  .englishRegular12PrimaryColorUnderline,
                            ),
                          ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/horizontal_stepper.dart';

import '../../../core/values/app_values.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/App_button.dart';
import '../controllers/complete_user_date_controller.dart';

class CompleteUserDateView extends GetView<CompleteUserDateController> {
  const CompleteUserDateView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: LocalKeys.kFillYourInformation.tr,
                style: AppTextStyles.englishBold16,
              ),
              InkWell(
                onTap: controller.skip,
                child: AppText(
                  text: LocalKeys.kSkip.tr,
                  style: AppTextStyles.englishRegular13Underline,
                ),
              ),
            ],
          ),
          const Gap(16),
          GetBuilder<CompleteUserDateController>(
            id: GetBuilderIDs.completeUserDateHorizontalStepper,
            builder: (controller) {
              return HorizontalStepper(
                width: 194.w,
                currentStep: controller.currentStep,
                totalSteps: controller.steps.length,
              );
            },
          ),
          const Gap(16),
          Expanded(
            child: GetBuilder<CompleteUserDateController>(
              id: GetBuilderIDs.completeUserDateHorizontalStepper,
              builder: (controller) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: AppPadding.p16),
                  child: Form(
                    key: controller.formKeys[controller.currentStep],
                    child: controller.steps[controller.currentStep],
                  ),
                );
              },
            ),
          ),
          GetBuilder<CompleteUserDateController>(
            id: GetBuilderIDs.completeUserDateHorizontalStepper,
            builder: (controller) {
              final isLastStep =
                  controller.currentStep == controller.steps.length - 1;
              final hasPreviousStep = controller.currentStep > 0;
              return Row(
                children: [
                  if (hasPreviousStep) ...[
                    Expanded(
                      flex: 1,
                      child: AppButton(
                        text: LocalKeys.kBack.tr,
                        onPressed: controller.goBackStep,
                        backgroundColor: AppColors.whiteText,
                        borderColor: AppColors.mediumGray,
                        hasBorder: true,
                        borderWidth: 1,
                        textColor: AppColors.blackText,
                        elevation: 0,
                      ),
                    ),

                    const Gap(8),
                  ],

                  Expanded(
                    flex: 2,
                    child: AppButton(
                      text: isLastStep
                          ? LocalKeys.kSave.tr
                          : LocalKeys.kNext.tr,
                      isLoading: controller.isNextLoading,
                      onPressed: controller.goNextStep,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

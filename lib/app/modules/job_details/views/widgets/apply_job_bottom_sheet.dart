import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_textfield.dart';
import 'package:job_finder/app/modules/job_details/controllers/job_details_controller.dart';

import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';

class ApplyJobBottomSheet extends GetView<JobDetailsController> {
  const ApplyJobBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      constraints: BoxConstraints(
        maxHeight: Get.height * 0.45,
        minHeight: Get.height * 0.45,
      ),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      padding: const EdgeInsets.all(AppPadding.p24),
      child: Form(
        key: controller.formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTextField(
              labelText: LocalKeys.kNotes.tr,
              hintText: LocalKeys.kNotesHintText.tr,
              controller: controller.notesController,
              focusNode: controller.notesFocusNode,
              fillColor: AppColors.whiteText,
              maxLines: 6,
              validator: (value) {
                return StringValidators.validateEmpty(value?.trim());
              },
            ),
            const Gap(16),
            GetBuilder<JobDetailsController>(
              id: GetBuilderIDs.applyButton,
              builder: (controller) => AppButton(
                text: LocalKeys.kApply.tr,
                onPressed: controller.sendApplyForJob,
                isLoading: controller.isLoadingApply,
                backgroundColor: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

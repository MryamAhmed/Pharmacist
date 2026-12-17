import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/helpers/string_validators.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_constants.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/app_values.dart';
import '../../../../../core/values/localization/get_builder_ids.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../core/widgets/app_textfield.dart';
import '../../controllers/edit_work_experience_data_controller.dart';

class EditJobExperienceItemWidget
    extends GetView<EditWorkExperienceDataController> {
  const EditJobExperienceItemWidget({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index != 0)
          Align(
            alignment: AlignmentDirectional.bottomEnd,
            child: InkWell(
              onTap: () {
                controller.removeJob(index);
              },
              child: Assets.images.icons.delete.svg(
                height: 18.spMin,
                width: 18.spMin,
              ),
            ),
          ),
        AppText(
          text: LocalKeys.kCompanyPharmacy.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        AppTextField(
          hintText: LocalKeys.kCompanyPharmacyName.tr,
          fillColor: AppColors.whiteText,
          controller: controller.jobs[index].companyController,
          keyboardType: TextInputType.name,
          validator: (value) {
            return StringValidators.validateEmpty(value);
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kJobTitle.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        AppTextField(
          hintText: LocalKeys.kPharmacist.tr,
          fillColor: AppColors.whiteText,
          controller: controller.jobs[index].jobTitleController,
          keyboardType: TextInputType.name,
          validator: (value) {
            return StringValidators.validateEmpty(value);
          },
        ),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText(
                    text: LocalKeys.kStartDate.tr,
                    style: AppTextStyles.englishSemiBold12,
                  ),
                  const Gap(8),
                  AppTextField(
                    hintText: AppConstants.dateMonthHint,
                    fillColor: AppColors.whiteText,
                    controller: controller.jobs[index].startDateController,
                    readOnly: true,
                    onTap: () => controller.pickStartDate(index),
                    validator: (value) {
                      return StringValidators.validateEmpty(value);
                    },
                    suffixIcon: Assets.images.icons.calendarIcon.svg(
                      width: 20.spMin,
                      height: 20.spMin,
                      colorFilter: const ColorFilter.mode(
                        AppColors.blackText,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText(
                    text: LocalKeys.kEndDate.tr,
                    style: AppTextStyles.englishSemiBold12,
                  ),
                  const Gap(8),
                  GetBuilder<EditWorkExperienceDataController>(
                    id: GetBuilderIDs.currentPositionCheckBox,
                    builder: (controller) {
                      final bool isCurrent =
                          controller.currentPosition == index;

                      return AppTextField(
                        hintText: AppConstants.dateMonthHint,
                        fillColor: isCurrent
                            ? AppColors.veryLightGray
                            : AppColors.whiteText,
                        controller: controller.jobs[index].endDateController,
                        readOnly: true,
                        onTap: () => controller.pickEndDate(index),
                        validator: (value) {
                          return isCurrent
                              ? null
                              : StringValidators.validateEmpty(value);
                        },
                        suffixIcon: Assets.images.icons.calendarIcon.svg(
                          width: 20.spMin,
                          height: 20.spMin,
                          colorFilter: const ColorFilter.mode(
                            AppColors.blackText,
                            BlendMode.srcIn,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        const Gap(12),
        Row(
          children: [
            SizedBox(
              height: 20.spMin,
              width: 20.spMin,
              child: GetBuilder<EditWorkExperienceDataController>(
                id: GetBuilderIDs.currentPositionCheckBox,
                builder: (controller) {
                  final bool isCurrent = controller.currentPosition == index;
                  return Checkbox(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    value: isCurrent,
                    checkColor: AppColors.blackText,
                    fillColor: WidgetStateProperty.all(Colors.white),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,

                    side: WidgetStateBorderSide.resolveWith(
                      (states) => const BorderSide(
                        color: AppColors.lightGray,
                        width: 1,
                      ),
                    ),
                    onChanged: (value) {
                      controller.onChangeCurrentPosition(index, value);
                    },
                  );
                },
              ),
            ),
            const Gap(8),
            AppText(
              text: LocalKeys.kThisIsMyPositionNow.tr,
              style: AppTextStyles.englishRegular12,
            ),
          ],
        ),
        if (index != controller.jobs.length - 1)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppPadding.p4),
            child: Divider(thickness: 1, color: AppColors.lightGray),
          ),
      ],
    );
  }
}

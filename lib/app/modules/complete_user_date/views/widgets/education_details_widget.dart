import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/form_dropdown.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/education_details_controller.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_constants.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../data/models/lookup_response_model.dart';

class EducationDetailsWidget extends GetView<EducationDetailsController> {
  const EducationDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: LocalKeys.kEducationDetails.tr,
          style: AppTextStyles.englishBold16,
        ),
        const Gap(16),
        AppText(
          text: LocalKeys.kUniversity.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<EducationDetailsController>(
          id: GetBuilderIDs.universitySelectButton,
          builder: (c) {
            if (controller.universitiesFailed) {
              return AppErrorWidget(onRetry: controller.getUniversities);
            }
            return FormDropdown<LookupResponseModel>(
              items: controller.universities?.data ?? [],
              initialValue: controller.selectedUniversity,
              onChanged: (LookupResponseModel? value) {
                controller.onSelectUniversity(value);
              },
              validator: (value) => StringValidators.validateEmpty(value?.name),
              itemLabel: (item) => item.name ?? "",
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kFaculty.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<EducationDetailsController>(
          id: GetBuilderIDs.facultySelectButton,
          builder: (c) {
            if (controller.facultiesFailed) {
              return AppErrorWidget(
                onRetry: () => controller.getFaculties(
                  controller.selectedUniversity!.id!,
                ),
              );
            }
            return FormDropdown<LookupResponseModel>(
              key: ValueKey(controller.selectedUniversity?.id),
              items: controller.faculties?.data ?? [],
              initialValue: controller.selectedFaculty,
              onChanged: (LookupResponseModel? value) {
                controller.onSelectFaculty(value);
              },
              validator: (value) => StringValidators.validateEmpty(value?.name),

              itemLabel: (item) => item.name ?? "",
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kSpecification.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        AppTextField(
          hintText: AppConstants.specificationHint,
          fillColor: AppColors.whiteText,
          controller: controller.specializationController,
          focusNode: controller.specializationFocusNode,
          validator: (value) {
            return StringValidators.validateEmpty(value);
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kLastDegree.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<EducationDetailsController>(
          id: GetBuilderIDs.lastDegreeSelectButton,
          builder: (c) {
            if (controller.degreesFailed) {
              return AppErrorWidget(onRetry: controller.getDegrees);
            }
            return FormDropdown<LookupResponseModel>(
              items: controller.lastDegrees?.data ?? [],
              initialValue: controller.selectedLastDegree,
              onChanged: (LookupResponseModel? value) {
                controller.onSelectLastDegree(value);
              },
              itemLabel: (item) => item.name ?? "",
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kYearOfGraduate.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        AppTextField(
          hintText: LocalKeys.kSelectHere.tr,
          fillColor: AppColors.whiteText,
          controller: controller.graduationYearController,
          focusNode: controller.graduationYearFocusNode,
          readOnly: true,
          onTap: () {
            controller.showYearPickerDialog(context);
          },
          validator: (value) => StringValidators.validateEmpty(value),
          suffixIcon: Assets.images.icons.arrowDownIcon.svg(
            height: 16.spMin,
            width: 16.spMin,
            colorFilter: const ColorFilter.mode(
              AppColors.blackText,
              BlendMode.srcIn,
            ),
          ),
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kGraduateLevel.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<EducationDetailsController>(
          id: GetBuilderIDs.graduationLevelSelectButton,
          builder: (c) {
            if (controller.graduationLevelsFailed) {
              return AppErrorWidget(onRetry: controller.getGraduationLevels);
            }
            return FormDropdown<LookupResponseModel>(
              items: controller.graduationLevels?.data ?? [],
              initialValue: controller.selectedGraduationLevel,
              onChanged: (LookupResponseModel? value) {
                controller.onSelectGraduationLevel(value);
              },
              itemLabel: (item) => item.name ?? "",
            );
          },
        ),
      ],
    );
  }
}

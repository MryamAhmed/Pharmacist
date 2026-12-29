import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_constants.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_custom_drop_down.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../data/models/lookup_response_model.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../shared/profile_editor.dart';
import '../controllers/edit_education_data_controller.dart';

class EditEducationDataView extends GetView<EditEducationDataController> {
  const EditEducationDataView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LeaveGuard(
      onLeave: controller.requestLeave,
      child: AppScaffold(
      onBack: controller.requestLeave,
      showAppBar: true,
      appBarTitle: LocalKeys.kEducation.tr,
      bottomNavigationBar: GetBuilder<EditEducationDataController>(
        id: GetBuilderIDs.educationSaveButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kSave.tr,
            onPressed: controller.onTapSave,
            isLoading: controller.isSaving,
            isDisabled:
                controller.isInitializing ||
                controller.loadFailed ||
                controller.isLoadingOptions,
            backgroundColor: AppColors.primaryColor,
          );
        },
      ),
      // Spinner until every field (and dropdown selection) is filled in.
      body: GetBuilder<EditEducationDataController>(
        id: GetBuilderIDs.editScreenInit,
        builder: (controller) => controller.isInitializing
            ? const AppLoadingWidget()
            : controller.loadFailed
            ? AppErrorWidget(onRetry: controller.initEditor)
            : SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: LocalKeys.kUniversity.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditEducationDataController>(
                id: GetBuilderIDs.universitySelectButton,
                builder: (c) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.universities?.data ?? [],
                    value: controller.selectedUniversity,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectUniversity(value);
                    },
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
              GetBuilder<EditEducationDataController>(
                id: GetBuilderIDs.facultySelectButton,
                builder: (c) {
                  if (controller.facultiesFailed) {
                    return AppErrorWidget(onRetry: controller.retryFaculties);
                  }
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.faculties?.data ?? [],
                    value: controller.selectedFaculty,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectFaculty(value);
                    },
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
              GetBuilder<EditEducationDataController>(
                id: GetBuilderIDs.lastDegreeSelectButton,
                builder: (c) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.lastDegrees?.data ?? [],
                    value: controller.selectedLastDegree,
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
              GetBuilder<EditEducationDataController>(
                id: GetBuilderIDs.graduationLevelSelectButton,
                builder: (c) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.graduationLevels?.data ?? [],
                    value: controller.selectedGraduationLevel,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectGraduationLevel(value);
                    },
                    itemLabel: (item) => item.name ?? "",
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

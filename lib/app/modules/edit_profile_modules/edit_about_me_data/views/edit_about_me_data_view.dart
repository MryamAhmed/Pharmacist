import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_constants.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_custom_drop_down.dart';
import '../../../../core/widgets/app_multi_select_drop_down.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../core/widgets/select_gender_widget.dart';
import '../../../../core/widgets/upload_photo_widget.dart';
import '../../../../data/models/lookup_response_model.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../shared/profile_editor.dart';
import '../controllers/edit_about_me_data_controller.dart';

class EditAboutMeDataView extends GetView<EditAboutMeDataController> {
  const EditAboutMeDataView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LeaveGuard(
      onLeave: controller.requestLeave,
      child: AppScaffold(
      onBack: controller.requestLeave,
      showAppBar: true,
      appBarTitle: LocalKeys.kAboutMe.tr,
      bottomNavigationBar: GetBuilder<EditAboutMeDataController>(
        id: GetBuilderIDs.profileSaveButton,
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
      body: GetBuilder<EditAboutMeDataController>(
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
                text: LocalKeys.kNationality.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.nationalitySelectButton,
                builder: (context) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.nationalities?.data ?? [],
                    value: controller.selectedNationality,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectNationality(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kUploadPhoto.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.profilePhotoUpload,
                builder: (context) {
                  return UploadPhotoWidget(
                    file: controller.profilePhoto,
                    onTapUploadFile: controller.pickProfilePhoto,
                    onDeleteFile: controller.deleteProfilePhoto,
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kIdNumber.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              AppTextField(
                hintText: AppConstants.idNumberHint,
                fillColor: AppColors.whiteText,
                controller: controller.idNumberController,
                keyboardType: TextInputType.number,
                focusNode: controller.idNumberFocusNode,
                validator: (value) {
                  return StringValidators.validateIdNumber(value);
                },
              ),
              const Gap(4),
              AppText(
                text: LocalKeys.kAddYourIdNumber.tr,
                style: AppTextStyles.englishSemiBold10Gray,
              ),

              const Gap(12),
              AppText(
                text: LocalKeys.kPhoneNumber.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              AppTextField(
                hintText: AppConstants.phoneNumberHint,
                fillColor: AppColors.whiteText,
                controller: controller.phoneNumberController,
                keyboardType: TextInputType.phone,
                focusNode: controller.phoneNumberFocusNode,
                validator: (value) {
                  return StringValidators.validateMobile(value);
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kDateOfBirth.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              AppTextField(
                hintText: AppConstants.dateHint,
                fillColor: AppColors.whiteText,
                controller: controller.dateOfBirthController,
                focusNode: controller.dateOfBirthFocusNode,
                readOnly: true,
                onTap: () => controller.pickBirthDate(),
                suffixIcon: Assets.images.icons.calendarIcon.svg(
                  width: 20.spMin,
                  height: 20.spMin,
                  colorFilter: const ColorFilter.mode(
                    AppColors.blackText,
                    BlendMode.srcIn,
                  ),
                ),
                validator: (value) {
                  return StringValidators.validateEmpty(value);
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kYearsOfExperience.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              AppTextField(
                hintText: AppConstants.experienceHint,
                fillColor: AppColors.whiteText,
                controller: controller.yearsOfExperienceController,
                keyboardType: TextInputType.number,
                focusNode: controller.yearsOfExperienceFocusNode,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                validator: StringValidators.validateYearsOfExperience,
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kGender.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.genderSelectButton,
                builder: (context) {
                  return GenderSelector(
                    selectedGender: controller.selectedGender,
                    onChanged: (value) {
                      controller.onSelectGender(value);
                    },
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kCity.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.citySelectButton,
                builder: (context) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.cities?.data ?? [],
                    value: controller.selectedCity,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectCity(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),

              const Gap(12),
              AppText(
                text: LocalKeys.kPreferredWorkArea.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.workAreaSelectButton,
                builder: (context) {
                  if (controller.workAreasFailed) {
                    return AppErrorWidget(onRetry: controller.retryWorkAreas);
                  }
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.workAreas?.data ?? [],
                    value: controller.selectedWorkArea,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectWorkArea(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kLanguage.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<EditAboutMeDataController>(
                id: GetBuilderIDs.languageSelectButton,
                builder: (context) {
                  return AppMultiSelectDropDown<String>(
                    selectedValues: controller.selectedLanguages,
                    itemLabel: (item) => item,
                    onTap: () {
                      controller.openMultiSelectDialog<String>(
                        items: AppConstants.availableLanguages,
                        selectedValues: controller.selectedLanguages,
                        itemLabel: (item) => item,
                        onChanged: controller.onSelectLanguages,
                        title: LocalKeys.kSelectHere.tr,
                      );
                    },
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

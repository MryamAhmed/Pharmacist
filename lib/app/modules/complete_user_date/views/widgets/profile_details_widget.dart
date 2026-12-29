import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_constants.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_multi_select_drop_down.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../core/widgets/form_dropdown.dart';
import '../../../../core/widgets/select_gender_widget.dart';
import '../../../../core/widgets/upload_photo_widget.dart';
import '../../../../data/models/lookup_response_model.dart';
import '../../controllers/profile_details_controller.dart';

class ProfileDetailsWidget extends GetView<ProfileDetailsController> {
  const ProfileDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: LocalKeys.kProfileDetails.tr,
          style: AppTextStyles.englishBold16,
        ),
        const Gap(16),
        AppText(
          text: LocalKeys.kNationality.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<ProfileDetailsController>(
          id: GetBuilderIDs.nationalitySelectButton,
          builder: (controller) {
            if (controller.nationalitiesFailed) {
              return AppErrorWidget(onRetry: controller.getNationalities);
            }
            return FormDropdown<LookupResponseModel>(
              items: controller.nationalities?.data ?? [],
              initialValue: controller.selectedNationality,
              itemLabel: (item) => item.name ?? "",
              onChanged: controller.onSelectNationality,
              validator: (value) => StringValidators.validateEmpty(value?.name),
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kUploadPhoto.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<ProfileDetailsController>(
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
          validator: StringValidators.validateEmpty,
          suffixIcon: Assets.images.icons.calendarIcon.svg(
            width: 20.spMin,
            height: 20.spMin,
            colorFilter: const ColorFilter.mode(
              AppColors.blackText,
              BlendMode.srcIn,
            ),
          ),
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
        GetBuilder<ProfileDetailsController>(
          id: GetBuilderIDs.genderSelectButton,
          builder: (controller) {
            return GenderSelector(
              selectedGender: controller.selectedGender,
              onChanged: controller.onSelectGender,
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kCity.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<ProfileDetailsController>(
          id: GetBuilderIDs.citySelectButton,
          builder: (controller) {
            if (controller.citiesFailed) {
              return AppErrorWidget(onRetry: controller.getCities);
            }
            return FormDropdown<LookupResponseModel>(
              items: controller.cities?.data ?? [],
              initialValue: controller.selectedCity,
              itemLabel: (item) => item.name ?? "",
              onChanged: controller.onSelectCity,
              validator: (value) => StringValidators.validateEmpty(value?.name),
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kPreferredWorkArea.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<ProfileDetailsController>(
          id: GetBuilderIDs.workAreaSelectButton,
          builder: (controller) {
            if (controller.workAreasFailed) {
              return AppErrorWidget(
                onRetry: () =>
                    controller.getWorkAreas(controller.selectedCity!.id!),
              );
            }
            return FormDropdown<LookupResponseModel>(
              key: ValueKey(controller.selectedCity?.id),
              items: controller.workAreas?.data ?? [],
              initialValue: controller.selectedWorkArea,
              itemLabel: (item) => item.name ?? "",
              onChanged: controller.onSelectWorkArea,
              validator: (value) => StringValidators.validateEmpty(value?.name),
            );
          },
        ),
        const Gap(12),
        AppText(
          text: LocalKeys.kLanguage.tr,
          style: AppTextStyles.englishSemiBold12,
        ),
        const Gap(8),
        GetBuilder<ProfileDetailsController>(
          id: GetBuilderIDs.languageSelectButton,
          builder: (controller) {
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
    );
  }
}

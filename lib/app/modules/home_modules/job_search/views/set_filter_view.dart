import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/set_filter_controller.dart';
import 'package:job_finder/app/modules/home_modules/job_search/views/widgets/select_job_type_widget.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_constants.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_custom_drop_down.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../core/widgets/range_slider_widget.dart';
import '../../../../data/models/lookup_response_model.dart';

class SetFilterView extends GetView<SetFilterController> {
  const SetFilterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      appBarTitle: LocalKeys.kFilter.tr,
      bottomNavigationBar: GetBuilder<SetFilterController>(
        id: GetBuilderIDs.applyButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kApply.tr,
            onPressed: controller.onApply,
            isLoading: controller.isLoadingApply,
          );
        },
      ),

      body: SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: LocalKeys.kCategory.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.selectCategory,
                builder: (controller) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.categories?.data ?? [],
                    value: controller.selectedCategory,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectCategory(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kSubCategory.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.selectSubCategory,
                builder: (controller) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.subCategories?.data ?? [],
                    value: controller.selectedSubCategory,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectSubCategory(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kCity.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.selectCity,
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
              Row(
                children: [
                  AppText(
                    text: LocalKeys.kSalary.tr,
                    style: AppTextStyles.englishSemiBold12,
                  ),
                  const Gap(2),
                  AppText(
                    text: "(${LocalKeys.kPerHour.tr})",
                    style: AppTextStyles.englishSemiBold10Gray,
                  ),
                ],
              ),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.salaryRangeSlider,
                builder: (controller) {
                  return AppRangeSlider(
                    values: controller.salaryRange,
                    min: 0,
                    max: 50,
                    labelBuilder: (value) => "${value.round()}K",
                    onChanged: controller.updateSalaryRange,
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kJobType.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.jobTypeSelect,
                builder: (context) {
                  return JobTypeSelector<LookupResponseModel>(
                    items: controller.jobTypes?.data ?? [],
                    selectedTypes: controller.selectedJobTypes,
                    onChanged: controller.onSelectTypes,
                    labelBuilder: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kJobWorkplace.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.workPlaceSelect,
                builder: (context) {
                  return JobTypeSelector<LookupResponseModel>(
                    items: controller.workPlaces?.data ?? [],
                    selectedTypes: controller.selectedWorkPlaces,
                    onChanged: controller.onSelectWorkPlaces,
                    labelBuilder: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kPositionLevel.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.selectPositionLevel,
                builder: (controller) {
                  return AppCustomDropDown<LookupResponseModel>(
                    items: controller.positionLevel?.data ?? [],
                    value: controller.selectedPositionLevel,
                    onChanged: (LookupResponseModel? value) {
                      controller.onSelectPositionLevel(value);
                    },
                    itemLabel: (item) => item.name ?? "",
                  );
                },
              ),
              const Gap(12),
              AppText(
                text: LocalKeys.kExperience.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              AppTextField(
                hintText: AppConstants.experienceHint,
                fillColor: AppColors.whiteText,
                controller: controller.experienceController,
                keyboardType: TextInputType.number,
                focusNode: controller.experienceFocusNode,
                suffixIcon: AppText(
                  text: LocalKeys.kYears.tr,
                  style: AppTextStyles.englishRegular12LabelBlackColor,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              const Gap(16),
            ],
          ),
        ),
      ),
    );
  }
}

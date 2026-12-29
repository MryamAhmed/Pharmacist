import 'package:flutter/material.dart';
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
import '../../../../core/widgets/app_error_widget.dart';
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
            isDisabled: controller.isLoadingLookups,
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
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: controller.onReset,
                  child: Text(LocalKeys.kReset.tr),
                ),
              ),
              AppText(
                text: LocalKeys.kCity.tr,
                style: AppTextStyles.englishSemiBold12,
              ),
              const Gap(8),
              GetBuilder<SetFilterController>(
                id: GetBuilderIDs.selectCity,
                builder: (context) {
                  if (controller.citiesFailed) {
                    return AppErrorWidget(onRetry: controller.getCities);
                  }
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
                    labelBuilder: (value) => "${value.round()}",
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
                  if (controller.jobTypesFailed) {
                    return AppErrorWidget(onRetry: controller.getJobTypes);
                  }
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
                  if (controller.workPlacesFailed) {
                    return AppErrorWidget(onRetry: controller.getWorkPlaceTypes);
                  }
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
                  if (controller.positionLevelsFailed) {
                    return AppErrorWidget(
                      onRetry: controller.getPositionLevels,
                    );
                  }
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

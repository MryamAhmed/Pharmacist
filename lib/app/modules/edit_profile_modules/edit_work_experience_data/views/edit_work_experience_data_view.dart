import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_work_experience_data/views/widgets/edit_job_experience_item_widget.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text.dart';
import '../controllers/edit_work_experience_data_controller.dart';

class EditWorkExperienceDataView
    extends GetView<EditWorkExperienceDataController> {
  const EditWorkExperienceDataView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      appBarTitle: LocalKeys.kWorkExperience.tr,
      bottomNavigationBar: GetBuilder<EditWorkExperienceDataController>(
        id: GetBuilderIDs.experienceSaveButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kSave.tr,
            onPressed: controller.onTapSave,
            isLoading: controller.isSaveLoading,
            backgroundColor: AppColors.primaryColor,
          );
        },
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: GetBuilder<EditWorkExperienceDataController>(
            id: GetBuilderIDs.experienceJobs,

            builder: (context) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...List.generate(controller.jobs.length, (index) {
                    return EditJobExperienceItemWidget(index: index);
                  }),
                  const Gap(16),
                  InkWell(
                    onTap: () {
                      controller.addJob();
                    },
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        radius: Radius.circular(8.r),
                        color: AppColors.dottedBorderColor,
                        dashPattern: const <double>[6, 6],
                        strokeWidth: 0.5,
                      ),
                      child: Container(
                        height: 50.h,
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: AppText(
                            text: LocalKeys.kAddAnotherJobExperience.tr,
                            style: AppTextStyles.englishBold14PrimaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

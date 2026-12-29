import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/complete_user_date_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/experience_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/job_experience_item_widget.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/values/localization/test_keys.dart';
import '../../../../core/widgets/app_text.dart';

class ExperienceDetailsWidget extends GetView<ExperienceDetailsController> {
  const ExperienceDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExperienceDetailsController>(
      id: GetBuilderIDs.experienceJobs,
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: LocalKeys.kExperienceDetails.tr,
              style: AppTextStyles.englishBold16,
            ),
            const Gap(8),
            AppText(
              text: LocalKeys.kFreshGraduateHint.tr,
              style: AppTextStyles.englishRegular12,
              maxLines: 2,
            ),
            TextButton(
              key: const Key(TestKeys.freshGraduateSkip),
              onPressed: () => Get.find<CompleteUserDateController>().skip(),
              child: Text(
                LocalKeys.kFreshGraduateSkip.tr,
                style: AppTextStyles.englishBold14PrimaryColor,
              ),
            ),
            const Gap(8),
            ...List.generate(controller.jobs.length, (index) {
              return JobExperienceItemWidget(index: index);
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
    );
  }
}

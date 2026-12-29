import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/job_details/controllers/job_details_controller.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';

class JobDetailsBottomNavBar extends GetView<JobDetailsController> {
  const JobDetailsBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            controller.toggleSave();
          },
          child: Container(
            height: 50.h,
            width: 50.h,
            padding: const EdgeInsets.all(AppPadding.p8),
            decoration: BoxDecoration(
              color: AppColors.whiteText,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: GetBuilder<JobDetailsController>(
              id: GetBuilderIDs.jobSaveButton,
              builder: (controller) => Icon(
                controller.isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ),
        const Gap(16),
        Expanded(
          child: GetBuilder<JobDetailsController>(
            id: GetBuilderIDs.jobDetailsView,
            builder: (controller) => AppButton(
              onPressed: controller.onApplyToJob,
              isDisabled: !controller.canApply,
              text: LocalKeys.kApplyNow.tr,
            ),
          ),
        ),
      ],
    );
  }
}

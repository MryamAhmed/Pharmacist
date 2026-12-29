import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/routes/app_pages.dart';

import '../../../gen/assets.gen.dart';
import '../../data/models/jobs_list_model.dart';
import '../values/app_text_style.dart';
import '../values/localization/local_keys.dart';
import '../values/localization/route_parameters.dart';
import 'app_cached_image.dart';
import 'app_text.dart';
import 'chip_widget.dart';

class JobCardWidget extends StatelessWidget {
  const JobCardWidget({super.key, required this.job, required this.onSave});
  final PharmacyJobModel job;
  final VoidCallback onSave;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: const [
          BoxShadow(
            color: AppColors.blackOpacity10,
            offset: Offset(0, 1),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  if (job.pharmacyPicture == null) return;
                  Get.toNamed(
                    Routes.PREVIEW_IMAGE,
                    arguments: {RouteParameters.imageUrl: job.pharmacyPicture},
                  );
                },
                child: Container(
                  height: 40.spMin,
                  width: 40.spMin,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: ClipOval(
                    child: AppImage(imageUrl: job.pharmacyPicture),
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: job.jobTitle ?? "",
                      style: AppTextStyles.englishBold14,
                    ),
                    const Gap(4),
                    AppText(
                      text: job.cityName ?? "",
                      style: AppTextStyles.englishRegular12,
                      noMaxLinesLimit: true,
                    ),
                  ],
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: onSave,
                behavior: HitTestBehavior.opaque,
                // The icon is small; the tap target around it is not.
                child: SizedBox.square(
                  dimension: 44,
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Icon(
                      (job.isSaved ?? false)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      size: 20.spMin,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(12),
          Wrap(
            spacing: 8.w,
            children: [
              // ChipWidget(
              //   child: AppText(
              //     text: "${job.distance} ${AppConstants.kmUnit}",
              //     style: AppTextStyles.englishSemiBold10,
              //   ),
              // ),
              if (job.experience != null)
                ChipWidget(
                  child: AppText(
                    text: "${job.experience}${LocalKeys.kYearsExperienceShort.tr}",
                    style: AppTextStyles.englishSemiBold10,
                  ),
                ),
              // if (job.shiftType != null)
              //   ChipWidget(
              //     child: AppText(
              //       text: "${job.shiftType}",
              //       style: AppTextStyles.englishSemiBold10,
              //     ),
              //   ),
              if (job.overallRate != null)
                ChipWidget(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        text: "${job.overallRate}",
                        style: AppTextStyles.englishSemiBold10,
                      ),
                      const Gap(4),
                      Assets.images.icons.star.svg(
                        height: 12.spMin,
                        width: 12.spMin,
                      ),
                    ],
                  ),
                ),
              // if (job.overNight)
              //   ChipWidget(
              //     backgroundColor: AppColors.blueBgCoLor,
              //     child: Assets.images.icons.bed.svg(height: 16.h, width: 24.w),
              //   ),
            ],
          ),
          const Gap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (job.hourRate != null)
                AppText(
                  text: "+${job.hourRate}${LocalKeys.kPerHourShort.tr}",
                  style: AppTextStyles.englishSemiBold10,
                ),
              AppText(
                text: DateFormatter.formatTimeAgo(job.createdDateTime),
                style: AppTextStyles.englishLight10,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

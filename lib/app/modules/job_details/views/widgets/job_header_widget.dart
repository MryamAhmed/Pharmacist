import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/widgets/app_cached_image.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_values.dart';

class JobHeaderWidget extends StatelessWidget {
  const JobHeaderWidget({super.key, required this.job});
  final JobDetailsResponseModel job;
  @override
  Widget build(BuildContext context) {
    final double circleSize = 84.spMin;
    final double halfCircle = circleSize * 0.7;

    return SizedBox(
      height: 114.h + halfCircle,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: halfCircle,
            left: 0,
            right: 0,
            child: Container(
              height: 114.h,
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p16.w,
                vertical: AppPadding.p16.h,
              ),
              decoration: const BoxDecoration(color: AppColors.blueBgCoLor),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppText(
                    text: job.job?.jobTitle ?? "",
                    style: AppTextStyles.englishBold16,
                  ),
                  Gap(8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: AppText(
                          text: job.pharmacy?.pharmacyName ?? "",
                          style: AppTextStyles.englishRegular16,
                        ),
                      ),
                      if (job.pharmacy?.cityName?.trim().isNotEmpty ??
                          false) ...[
                        const Gap(16),
                        Flexible(
                          child: AppText(
                            text: "•  ${job.pharmacy!.cityName}",
                            style: AppTextStyles.englishRegular16,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              height: circleSize,
              width: circleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 1.r, color: AppColors.primaryColor),
              ),
              child: ClipOval(
                child: AppImage(imageUrl: job.pharmacy?.pharmacyPicture),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

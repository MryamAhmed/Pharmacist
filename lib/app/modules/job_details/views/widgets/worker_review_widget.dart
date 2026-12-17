import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/widgets/app_cached_image.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/widgets/rating_widget.dart';
import '../../../../data/models/rating_model.dart';

class WorkerReviewWidget extends StatelessWidget {
  const WorkerReviewWidget({super.key, required this.rating});
  final RatingModel rating;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p12),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor4,
            offset: Offset(0, 4),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 24.spMin,
                width: 24.spMin,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: ClipOval(
                  child: AppImage(imageUrl: rating.profilePicture),
                ),
              ),
              const Gap(8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: rating.reviewerName ?? "",
                      style: AppTextStyles.englishBold14,
                    ),
                    AppText(
                      text: rating.reviewerPosition ?? "",
                      style: AppTextStyles.englishRegular12LabelBlackColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(8),
          RatingWidget(
            rating: rating.rate ?? 0,
            interactive: false,
            onChanged: (newValue) {},
            size: 14,
          ),
          const Gap(8),
          AppText(
            text: rating.comment ?? "",
            style: AppTextStyles.englishRegular12,
            noMaxLinesLimit: true,
          ),
        ],
      ),
    );
  }
}

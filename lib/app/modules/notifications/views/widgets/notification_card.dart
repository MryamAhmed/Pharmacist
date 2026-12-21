import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';
import 'package:job_finder/app/data/models/notification.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/values/localization/local_keys.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification});
  final NotificationModel notification;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: notification.isRead ? AppColors.whiteText : AppColors.blueBgCoLor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40.spMin,
            width: 40.spMin,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: ClipOval(
              child: Image.asset(Assets.images.backgrounds.jobImage.path),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: notification.title,
                  style: AppTextStyles.englishBold14,
                ),
                const Gap(6),
                AppText(
                  text: notification.body,
                  maxLines: 3,
                  style: AppTextStyles.englishRegular12,
                ),
                const Gap(8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: DateFormatter.formatTimeAgo(notification.createdAt),
                      style: AppTextStyles.englishRegular10,
                    ),
                    InkWell(
                      onTap: () {},
                      child: AppText(
                        text: LocalKeys.kDelete.tr,
                        style: AppTextStyles.englishRegular12Red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

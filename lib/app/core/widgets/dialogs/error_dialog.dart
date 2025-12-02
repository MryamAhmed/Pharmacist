import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../values/app_colors.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../app_text.dart';

class ErrorDialog extends StatelessWidget {
  final VoidCallback? callAfter2Seconds;
  final String title;
  final String? message;

  const ErrorDialog({
    Key? key,
    this.callAfter2Seconds,
    required this.title,
    this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Get.back();
      if (callAfter2Seconds != null) {
        callAfter2Seconds?.call();
      }
    });
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteText,
          borderRadius: BorderRadius.circular(24.r),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: AppPadding.p16,
          horizontal: AppPadding.p24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppPadding.p16),
              child: Assets.images.icons.warning.svg(),
            ),
            AppText(
              key: Key(title),
              text: title,
              style: AppTextStyles.englishRegular16,
              maxLines: 10,
              textAlign: TextAlign.center,
            ),
            const Gap(4),
            if (message != null)
              AppText(
                key: Key(message!),
                text: message!,
                style: AppTextStyles.englishLight12.copyWith(
                  color: AppColors.subTitleBlackColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

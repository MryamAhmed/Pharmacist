import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../values/app_colors.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../app_text.dart';

class SuccessDialog extends StatelessWidget {
  final VoidCallback? callAfter2Seconds;
  final String title;
  final String? message;
  final Widget? gapBetweenTitleAndMessage;
  final TextStyle? messageStyle;
  final String? imagePath;
  const SuccessDialog({
    Key? key,
    this.callAfter2Seconds,
    required this.title,
    this.message,
    this.gapBetweenTitleAndMessage,
    this.messageStyle,
    this.imagePath,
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
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(imagePath ?? Assets.images.icons.success.path),
            const Gap(16),
            AppText(
              key: Key(title),
              text: title,
              style: AppTextStyles.englishBold16,
              textAlign: TextAlign.center,
            ),
            gapBetweenTitleAndMessage ?? const Gap(4),
            if (message != null)
              AppText(
                key: Key(message!),
                textAlign: TextAlign.center,
                text: message!,
                style: messageStyle ?? AppTextStyles.englishRegular12,
                maxLines: 3,
              ),
          ],
        ),
      ),
    );
  }
}

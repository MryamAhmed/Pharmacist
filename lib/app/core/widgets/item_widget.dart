import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import 'app_text.dart';

class ItemWidget extends StatelessWidget {
  final Widget icon;
  final String text;
  final String testKey;
  final VoidCallback onTap;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool needBorder;
  final List<BoxShadow>? boxShadow;
  final Widget? gapBetweenIconAndText;
  const ItemWidget({
    super.key,
    required this.icon,
    required this.text,
    required this.testKey,
    required this.onTap,
    this.textColor,
    this.padding,
    this.backgroundColor,
    this.needBorder = true,
    this.boxShadow,
    this.gapBetweenIconAndText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: Get.width,
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: AppPadding.p14,
              horizontal: AppPadding.p12,
            ),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.whiteText,
          borderRadius: BorderRadius.circular(12.r),
          border: needBorder
              ? Border.all(color: AppColors.disabledButtonColor)
              : null,
          boxShadow: boxShadow,
        ),
        child: Row(
          children: [
            icon,
            gapBetweenIconAndText ?? const Gap(8),
            AppText(
              key: Key(testKey),
              text: text,
              style: AppTextStyles.montserratArabicLight14.copyWith(
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

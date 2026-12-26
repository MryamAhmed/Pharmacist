import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/widgets/app_text.dart';

class SettingItem extends StatelessWidget {
  const SettingItem({
    super.key,
    required this.text,
    this.icon,
    this.iconData,
    required this.onTap,
    this.trailing,
  }) : assert(icon != null || iconData != null);
  final String text;

  /// SVG asset path. Use [iconData] instead when there is no asset.
  final String? icon;
  final IconData? iconData;
  final VoidCallback onTap;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p12),
        decoration: BoxDecoration(
          color: AppColors.whiteText,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            if (icon != null)
              SvgPicture.asset(icon!, height: 24.spMin, width: 24.spMin)
            else
              Icon(iconData, size: 24.spMin, color: AppColors.blackText),
            const Gap(8),
            AppText(text: text, style: AppTextStyles.englishRegular12),
            const Spacer(),
            trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 14.spMin),
          ],
        ),
      ),
    );
  }
}

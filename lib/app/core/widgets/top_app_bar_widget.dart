import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/test_keys.dart';
import 'app_text.dart';

class TopAppBarWidget extends StatelessWidget {
  final Widget? leading;
  final Widget? trailing;
  final String? title;
  final bool showBackButton;
  final Color? titleColor;
  final Function()? onTrailingPressed;
  final Function()? onLeadingPressed;
  final Function()? onBackPressed;
  final bool centerTitle;

  const TopAppBarWidget({
    Key? key,
    this.leading,
    this.trailing,
    this.title,
    this.showBackButton = true,
    this.titleColor,
    this.onTrailingPressed,
    this.onLeadingPressed,
    this.onBackPressed,
    this.centerTitle = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p16,
        vertical: AppPadding.p20,
      ),
      child: AppBar(
        toolbarHeight: 40.h,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: centerTitle,
        leading: showBackButton && leading == null
            ? IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.whiteText,
                  size: 20.spMin,
                ),
                onPressed: onBackPressed ?? () => Get.back(),
              )
            : leading,
        title: (title != null)
            ? AppText(
                key: const Key(TestKeys.topAppBar),
                text: title!,
                style: AppTextStyles.montserratArabicLight16.copyWith(
                  color: titleColor ?? AppColors.whiteText,
                ),
              )
            : null,
        actions: trailing != null ? [trailing!] : [],
      ),
    );
  }
}

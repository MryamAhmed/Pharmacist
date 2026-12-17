import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';

class EditItemWidget extends StatelessWidget {
  const EditItemWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    required this.onTapEdit,
  });
  final String title;
  final String icon;
  final Widget? child;
  final VoidCallback? onTapEdit;
  @override
  Widget build(BuildContext context) {
    final isEmpty = child == null;
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(icon, height: 24.spMin, width: 24.spMin),
              const Gap(2),
              AppText(text: title, style: AppTextStyles.englishBold14),
              const Spacer(),
              InkWell(
                onTap: onTapEdit,
                child: Assets.images.icons.edit.svg(
                  height: 24.spMin,
                  width: 24.spMin,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppPadding.p12),
            child: Divider(color: AppColors.dividerColor, thickness: 0.5),
          ),
          if (!isEmpty)
            child!
          else
            InkWell(
              onTap: onTapEdit,
              child: Center(
                child: AppText(
                  text: "${LocalKeys.kTapToFill.tr} $title",
                  style: AppTextStyles.englishRegular12LabelBlackColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

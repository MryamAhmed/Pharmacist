import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/localization/local_keys.dart';
import '../values/localization/test_keys.dart';
import 'app_text.dart';

class EmptyWidget extends StatelessWidget {
  final String title;
  final double? height;
  final bool showDescription;
  final Widget? icon;
  const EmptyWidget({
    super.key,
    required this.title,
    this.height,
    this.showDescription = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? Get.height * 0.7,
      width: Get.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? Assets.images.icons.closeCircle.svg(),
          const Gap(16),
          AppText(
            textAlign: TextAlign.center,
            key: const Key(TestKeys.emptyTitleText),
            text: title,
            style: AppTextStyles.montserratArabicRegular16,
          ),
          const Gap(8),
          if (showDescription)
            AppText(
              textAlign: TextAlign.center,
              key: const Key(TestKeys.emptySubText),
              text: LocalKeys
                  .kWeWillDisplayTheContentHereWhenTheAppropriateDataIsAvailable
                  .tr,
              style: AppTextStyles.montserratArabicLight16.copyWith(
                color: AppColors.subTitleBlackColor,
              ),
              maxLines: 3,
            ),
        ],
      ),
    );
  }
}

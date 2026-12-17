import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/local_keys.dart';
import '../values/localization/test_keys.dart';
import 'app_text.dart';

class EmptyWidget extends StatelessWidget {
  final String title;
  final double? height;
  final String? description;
  final String? image;
  const EmptyWidget({
    super.key,
    required this.title,
    this.height,
    this.description,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? Get.height * 0.7,
      width: Get.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            textAlign: TextAlign.center,
            key: const Key(TestKeys.emptyTitleText),
            text: title,
            style: AppTextStyles.englishBold16,
          ),
          const Gap(8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p48),
            child: AppText(
              textAlign: TextAlign.center,
              key: const Key(TestKeys.emptySubText),
              text:
                  description ??
                  LocalKeys
                      .kWeWillDisplayTheContentHereWhenTheAppropriateDataIsAvailable
                      .tr,
              style: AppTextStyles.englishRegular12,
              maxLines: 3,
            ),
          ),
          const Gap(16),
          image != null
              ? SvgPicture.asset(image!, height: 210.h, width: 220.w)
              : Assets.images.icons.emptySaved.svg(height: 210.h, width: 220.w),
        ],
      ),
    );
  }
}

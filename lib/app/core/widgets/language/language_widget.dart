import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../data/models/language_model.dart';
import '../../values/app_colors.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../../values/localization/test_keys.dart';
import '../app_text.dart';

class LanguageWidget extends StatelessWidget {
  final LanguageModel language;
  final Function()? onTap;

  const LanguageWidget({
    super.key,
    required this.language,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.1,
      width: Get.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p8,
                vertical: AppPadding.p4,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Row(
                children: [
                  AppText(
                    key: const Key(TestKeys.language),
                    text: language.languageName.tr,
                    style: AppTextStyles.montserratArabicLight14.copyWith(
                      color: AppColors.subTitleBlackColor,
                    ),
                  ),
                  const Gap(8),
                  Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: SvgPicture.asset(
                      language.languageFlag,
                      width: 16.h,
                      height: 16.h,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

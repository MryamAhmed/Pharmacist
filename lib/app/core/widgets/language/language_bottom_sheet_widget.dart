import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../data/models/language_model.dart';
import '../../../data/services/language_service.dart';
import '../../values/app_colors.dart';
import '../../values/app_constants.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../../values/localization/get_builder_ids.dart';
import '../../values/localization/local_keys.dart';
import '../../values/localization/test_keys.dart';
import '../app_text.dart';
import 'bottom_sheet_item_widget.dart';

class LanguageBottomSheetWidget extends GetView<LanguageService> {
  final bool useAsAWidget;
  final LanguageModel? language;
  final Function(LanguageModel)? onLanguageTap;
  const LanguageBottomSheetWidget({
    super.key,
    this.useAsAWidget = false,
    this.language,
    this.onLanguageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      constraints: BoxConstraints(
        maxHeight: Get.height * 0.6,
        minHeight: Get.height * 0.46,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(12),
            Container(
              height: 6.h,
              width: 80.w,
              decoration: BoxDecoration(
                color: AppColors.bottomSheetHolderColor,
                borderRadius: BorderRadius.circular(100.r),
              ),
            ),
            const Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  key: const Key(TestKeys.appLanguage),
                  text: LocalKeys.kApplicationLanguage.tr,
                  style: AppTextStyles.englishRegular16,
                ),
                InkWell(
                  onTap: () {
                    controller.closeLanguageBottomSheet();
                  },
                  child: Icon(
                    Icons.close,
                    size: 30.spMin,
                    color: AppColors.blackText,
                  ),
                ),
              ],
            ),
            const Gap(16),
            GetBuilder<LanguageService>(
              id: GetBuilderIDs.languageService,
              builder: (languageService) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      ...AppConstants.languages
                          .mapIndexed(
                            (index, lang) => Column(
                              children: [
                                SelectItemWidget(
                                  svgIcon: lang.languageFlag,
                                  name: lang.languageName,
                                  isSelected: useAsAWidget
                                      ? language?.languageCode ==
                                            lang.languageCode
                                      : languageService.isLanguageSelected(
                                          lang.languageCode,
                                        ),
                                  onTap: () async {
                                    if (onLanguageTap != null) {
                                      onLanguageTap!(lang);
                                    } else {
                                      controller.onLanguageTap(
                                        lang.languageCode,
                                      );
                                    }
                                  },
                                ),
                                const Gap(12),
                              ],
                            ),
                          )
                          .toList(),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

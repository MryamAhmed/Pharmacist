import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/utliz/url_launcher_util.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_text_style.dart';
import '../../../core/values/app_values.dart';
import '../../../core/values/client_info.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/App_button.dart';
import '../../../core/widgets/app_scaffold.dart';

class SupportView extends StatelessWidget {
  const SupportView({
    super.key,
    this.whatsappNumber = ClientInfo.supportWhatsapp,
  });

  final String whatsappNumber;

  Future<void> _openWhatsapp() async {
    if (!await AppUrlLauncher.openWhatsapp(whatsappNumber)) {
      showCustomSnackBar(title: LocalKeys.kCouldNotOpenWhatsapp.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasNumber = whatsappNumber.isNotEmpty;

    return AppScaffold(
      showAppBar: true,
      appBarTitle: LocalKeys.kCustomerSupport.tr,
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppPadding.p16),
          decoration: BoxDecoration(
            color: AppColors.whiteText,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocalKeys.kContactUsOnWhatsapp.tr,
                style: AppTextStyles.englishBold16,
              ),
              const Gap(8),
              Text(
                LocalKeys.kSupportDescription.tr,
                style: AppTextStyles.englishRegular12LabelBlackColor,
              ),
              const Gap(16),
              Center(
                child: Text(
                  hasNumber
                      ? '+$whatsappNumber'
                      : LocalKeys.kSupportComingSoon.tr,
                  textDirection: hasNumber ? TextDirection.ltr : null,
                  style: AppTextStyles.englishBold16.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              const Gap(16),
              AppButton(
                text: LocalKeys.kOpenWhatsappChat.tr,
                onPressed: _openWhatsapp,
                isDisabled: !hasNumber,
                backgroundColor: AppColors.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

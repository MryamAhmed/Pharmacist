import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/local_keys.dart';
import '../values/localization/test_keys.dart';
import 'app_text.dart';

/// Shown when a load failed, so a failure never looks like "no data".
class AppErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final String? message;
  const AppErrorWidget({super.key, required this.onRetry, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(
              key: const Key(TestKeys.errorText),
              text: message ?? LocalKeys.kSomethingWentWrong.tr,
              textAlign: TextAlign.center,
              style: AppTextStyles.englishBold16,
              maxLines: 3,
            ),
            const Gap(12),
            TextButton(
              key: const Key(TestKeys.retryButton),
              onPressed: onRetry,
              child: Text(LocalKeys.kTryAgain.tr),
            ),
          ],
        ),
      ),
    );
  }
}

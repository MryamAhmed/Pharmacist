import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../gen/assets.gen.dart';

class AppScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final EdgeInsets? bodyPadding;
  final bool showAppBar;
  final String? appBarTitle;
  final double? appBarHeight;

  /// Replaces the default pop of the app bar's back button.
  final VoidCallback? onBack;
  const AppScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.bodyPadding,
    this.showAppBar = false,
    this.appBarTitle,
    this.appBarHeight,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar:
          appBar ??
          (showAppBar
              ? AppBar(
                  toolbarHeight: appBarHeight ?? 40.h,
                  centerTitle: false,
                  title: (appBarTitle != null)
                      ? AppText(
                          text: appBarTitle!,
                          style: AppTextStyles.englishBold16,
                        )
                      : null,
                  titleSpacing: 0,
                  leading: Padding(
                    padding: const EdgeInsets.all(AppPadding.p4),
                    child: InkWell(
                      onTap: onBack ?? () => Get.back(),
                      child: Assets.images.icons.back.svg(
                        height: 40.spMin,
                        width: 40.spMin,
                      ),
                    ),
                  ),
                )
              : null),
      body: SafeArea(
        child: Padding(
          padding:
              bodyPadding ??
              const EdgeInsets.symmetric(
                vertical: AppPadding.p16,
                horizontal: AppPadding.p24,
              ),
          child: body,
        ),
      ),

      bottomNavigationBar: bottomNavigationBar == null
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppPadding.p24) +
                    const EdgeInsets.only(bottom: AppPadding.p16),
                child: bottomNavigationBar!,
              ),
            ),

      floatingActionButton: floatingActionButton,
    );
  }
}

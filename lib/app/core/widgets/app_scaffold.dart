import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../values/app_colors.dart';
import '../values/app_values.dart';
import 'top_app_bar_widget.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required super.key,
    required this.body,
    this.bodyHeight,
    this.topWidget,
    this.title,
    this.showBackButton = true,
    this.showUserAppBar = false,
    this.onBackPressed,
    this.bodyPadding,
    this.showBottomNavigationBar = false,
    this.bottomNavigationBarHeight,
    this.bottomNavigationBar,
    this.onRefresh,
    this.scrollController,
    this.physics,
    this.centerTitle = true,
    this.centerBody = false,
    this.topBarTrailing,
    this.hasNoScroll = false,
    this.positionedWidgets,
    this.gapPercentageBeforeBody = 0.12,
    this.refreshIndicatorEnabled = true,
  });

  final double? bodyHeight;
  final Widget body;
  final Widget? topWidget;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final String? title;
  final bool showUserAppBar;
  final double? bodyPadding;
  final bool showBottomNavigationBar;
  final double? bottomNavigationBarHeight;
  final Widget? bottomNavigationBar;
  final Future<void> Function()? onRefresh;
  final ScrollController? scrollController;
  final ScrollPhysics? physics;
  final bool centerTitle;
  final bool centerBody;
  final Widget? topBarTrailing;
  final hasNoScroll;
  final List<Widget>? positionedWidgets;
  final double gapPercentageBeforeBody;
  final bool refreshIndicatorEnabled;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: showBottomNavigationBar
          ? Container(
              height: bottomNavigationBarHeight,
              width: Get.width,
              color: AppColors.whiteText,
              child: bottomNavigationBar,
            )
          : null,
      resizeToAvoidBottomInset: true,
      key: key,
      body: SafeArea(
        top: false,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Top bar
            Positioned(
              top: showUserAppBar ? 22.h : 4.h,
              left: 0,
              right: 0,
              child: showUserAppBar
                  ? Container()
                  : topWidget ??
                        TopAppBarWidget(
                          title: title,
                          showBackButton: showBackButton,
                          onBackPressed: onBackPressed,
                          centerTitle: centerTitle,
                          trailing: topBarTrailing,
                        ),
            ),
            // Main content
            Column(
              children: [
                Gap(Get.height * gapPercentageBeforeBody),
                Expanded(
                  child: RefreshIndicator(
                    notificationPredicate: (notification) =>
                        refreshIndicatorEnabled,
                    onRefresh: onRefresh ?? () async {},
                    child: Container(
                      width: Get.width,
                      height: !showUserAppBar && title == null
                          ? Get.height * 0.9
                          : Get.height * 0.88,
                      decoration: BoxDecoration(
                        color: AppColors.whiteText,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.r),
                          topRight: Radius.circular(24.r),
                        ),
                      ),
                      child: Builder(
                        builder: (context) {
                          final content = Padding(
                            padding: EdgeInsets.all(
                              bodyPadding ?? AppPadding.p16,
                            ),
                            child: Column(
                              children: [
                                body,
                                Gap(MediaQuery.of(context).viewInsets.bottom),
                                // Add extra padding at the bottom to account for keyboard
                              ],
                            ),
                          );
                          if (hasNoScroll) return content;
                          final scrollableContent = SingleChildScrollView(
                            controller: scrollController,
                            physics:
                                physics ??
                                const AlwaysScrollableScrollPhysics(),
                            child: content,
                          );
                          if (centerBody) {
                            return Center(child: scrollableContent);
                          }
                          return scrollableContent;
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (positionedWidgets != null) ...positionedWidgets!,
          ],
        ),
      ),
    );
  }
}

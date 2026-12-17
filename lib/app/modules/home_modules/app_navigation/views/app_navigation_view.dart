import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/home_modules/app_navigation/views/widgets/bottom_nav_item.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../controllers/app_navigation_controller.dart';

class AppNavigationView extends GetView<AppNavigationController> {
  const AppNavigationView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppNavigationController>(
      id: GetBuilderIDs.homeBottomNav,
      builder: (_) {
        final int current = controller.selectedIndex;
        final currentPage = controller.pages[current];
        return AppScaffold(
          bottomNavigationBar: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BottomNavItem(
                selectedAsset: Assets.images.icons.homeFilled,
                unSelectedAsset: Assets.images.icons.home,
                index: 0,
                current: current,
                onTap: controller.onTabSelected,
              ),
              BottomNavItem(
                selectedAsset: Assets.images.icons.saveFilled,
                unSelectedAsset: Assets.images.icons.save,
                index: 1,
                current: current,
                onTap: controller.onTabSelected,
              ),
              BottomNavItem(
                selectedAsset: Assets.images.icons.searchFilled,
                unSelectedAsset: Assets.images.icons.search,
                index: 2,
                current: current,
                onTap: controller.onTabSelected,
              ),
              BottomNavItem(
                selectedAsset: Assets.images.icons.chatFilled,
                unSelectedAsset: Assets.images.icons.chat,
                index: 3,
                current: current,
                onTap: controller.onTabSelected,
              ),
              BottomNavItem(
                selectedAsset: Assets.images.icons.userFilled,
                unSelectedAsset: Assets.images.icons.user,
                index: 4,
                current: current,
                onTap: controller.onTabSelected,
              ),
            ],
          ),
          bodyPadding: current == controller.pages.length - 1
              ? EdgeInsets.zero
              : null,
          body: currentPage,
        );
      },
    );
  }
}

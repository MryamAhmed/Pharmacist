import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/modules/settings/views/widgets/setting_item.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: LocalKeys.kSetting.tr,
      showAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            GetBuilder<SettingsController>(
              id: GetBuilderIDs.switchNotifications,
              builder: (context) {
                return Stack(
                  alignment: AlignmentDirectional.centerEnd,
                  children: [
                    SettingItem(
                      text: LocalKeys.kNotifications.tr,
                      icon: Assets.images.icons.notificationsIcon.path,
                      onTap: () {},
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          padding: EdgeInsets.zero,
                          value: controller.showNotifications,
                          onChanged: (value) {
                            controller.switchNotifications(value);
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const Gap(12),
            SettingItem(
              text: LocalKeys.kPassword.tr,
              icon: Assets.images.icons.changePassword.path,
              onTap: controller.navigateToChangePassword,
            ),
            const Gap(12),
            SettingItem(
              text: LocalKeys.kTermsAndConditions.tr,
              iconData: Icons.description_outlined,
              onTap: controller.navigateToTerms,
            ),
            const Gap(12),
            SettingItem(
              text: LocalKeys.kPrivacyPolicy.tr,
              iconData: Icons.privacy_tip_outlined,
              onTap: controller.navigateToPrivacyPolicy,
            ),
            const Gap(12),
            SettingItem(
              text: LocalKeys.kCustomerSupport.tr,
              iconData: Icons.support_agent_outlined,
              onTap: controller.navigateToSupport,
            ),
            const Gap(12),
            SettingItem(
              text: LocalKeys.kLogout.tr,
              icon: Assets.images.icons.logout.path,
              onTap: controller.onTapLogout,
            ),
            const Gap(12),
          ],
        ),
      ),
    );
  }
}

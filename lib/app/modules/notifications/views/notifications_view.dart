import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/modules/notifications/views/widgets/notification_card.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/widgets/empty_widget.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: LocalKeys.kNotifications.tr,
      showAppBar: true,
      body: controller.notifications.isEmpty
          ? EmptyWidget(
              title: LocalKeys.kNoNotifications.tr,
              description: LocalKeys.kNoNotificationsDesc.tr,
              image: Assets.images.icons.emptyNotification.path,
            )
          : ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) => NotificationCard(
                notification: controller.notifications[index],
              ),
              separatorBuilder: (context, index) => const Gap(12),
              itemCount: controller.notifications.length,
            ),
    );
  }
}

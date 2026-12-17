import 'package:get/get.dart';

import '../../../data/models/notification.dart';

class NotificationsController extends GetxController {
  List<NotificationModel> notifications = [
    NotificationModel(
      title: "Application sent",
      description:
          "Applications for Google companies have entered for company review",
      date: "25 minutes ago",
      read: false,
    ),

    NotificationModel(
      title: "Application sent",
      description:
          "Applications for Google companies have entered for company review",
      date: "25 minutes ago",
      read: true,
    ),
  ];
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}

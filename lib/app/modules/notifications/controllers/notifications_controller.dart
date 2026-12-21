import 'dart:developer';

import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../data/models/notification.dart';
import '../../../data/providers/notifications_provider.dart';

class NotificationsController extends GetxController {
  final NotificationsProvider notificationsProvider =
      Get.find<NotificationsProvider>();
  List<NotificationModel> notifications = [];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  Future<void> getNotifications() async {
    isLoading = true;
    update([GetBuilderIDs.notificationsList]);
    try {
      final result = await notificationsProvider.getNotifications();
      notifications = result.data?.data ?? [];
    } catch (e) {
      log(e.toString());
      if (e is ApiException) {
        showCustomSnackBar(title: e.message, isError: true);
      }
    } finally {
      isLoading = false;
      update([GetBuilderIDs.notificationsList]);
    }
  }
}

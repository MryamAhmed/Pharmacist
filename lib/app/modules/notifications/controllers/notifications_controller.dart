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

  /// Set when the last request failed, so a failure never looks like
  /// "no notifications".
  String? errorMessage;

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  /// [showLoader] is false for pull-to-refresh, which has its own indicator.
  Future<void> getNotifications({bool showLoader = true}) async {
    if (showLoader) {
      isLoading = true;
      update([GetBuilderIDs.notificationsList]);
    }
    try {
      final result = await notificationsProvider.getNotifications();
      if (result.data == null && !result.success) {
        _onLoadFailed(ApiException.fromBody({'message': result.message}));
      } else {
        notifications = result.data?.data ?? [];
        errorMessage = null;
      }
    } catch (e) {
      log(e.toString());
      _onLoadFailed(e);
    } finally {
      isLoading = false;
      update([GetBuilderIDs.notificationsList]);
    }
  }

  void _onLoadFailed(Object error) {
    errorMessage = ApiException.messageOf(error);
    // With a list on screen there is no error view, so use a snackbar.
    if (notifications.isNotEmpty) {
      showCustomSnackBar(title: errorMessage!, isError: true);
    }
  }
}

import 'package:get/get.dart';

import '../../../data/providers/notifications_provider.dart';
import '../controllers/notifications_controller.dart';

class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationsProvider>(() => NotificationsProvider());
    Get.lazyPut<NotificationsController>(() => NotificationsController());
  }
}

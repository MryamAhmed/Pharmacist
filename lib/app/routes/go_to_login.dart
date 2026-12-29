import 'package:get/get.dart';

import 'app_pages.dart';

/// Returns to the Login screen already in the stack, or opens one. A second
/// Login screen would share the first one's controller, which GetX disposes
/// together with the first screen.
void goToLogin() {
  if (Get.currentRoute == Routes.LOGIN) return;
  var found = false;
  Get.until((route) {
    found = route.settings.name == Routes.LOGIN;
    return found || route.isFirst;
  });
  if (!found) Get.offAllNamed(Routes.LOGIN);
}

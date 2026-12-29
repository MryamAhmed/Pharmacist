import 'package:get/get.dart';

/// Pops the current screen, sheet or dialog. `Get.back()` only closes an open
/// snackbar and returns, which leaves the route on screen.
void closeRoute<T>([T? result]) => Get.key.currentState?.pop(result);

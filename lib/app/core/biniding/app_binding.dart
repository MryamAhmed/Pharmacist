import 'package:get/get.dart';

import '../../data/providers/auth_provider.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/internet_connectivity_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<InternetConnectivityService>(InternetConnectivityService());
    Get.put<AuthProvider>(AuthProvider());

    Get.put<AuthService>(AuthService());
  }
}

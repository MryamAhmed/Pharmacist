import 'package:get/get.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';

import '../providers/auth_provider.dart';

class AuthService extends GetxController {
  final AuthProvider userAuthProvider = Get.find<AuthProvider>();
  final SecureStorageService secureStorageService =
      Get.find<SecureStorageService>();

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> _initialize() async {
    // try {
    //   if (await getUserData()) {
    //     updateUserData(userData!);
    //   }
    // } catch (e) {
    //   rethrow;
    // }
  }
  void onInitApp() async {
    // if (await userIsLoggedIn()) {
    //   await _initialize();
    //   if (userData != null) handleNavigation(userData?.status ?? 0);
    //
    //   /// TODO: remove this in refactor
    //   /* final String? status = await secureStorageService.readFromStorage(
    //     SecureStorageConstant.kStatus,
    //   );
    //     if (status != '3') {
    //     await _initialize();
    //     if (userData?.status != null) handleNavigation(userData!.status!);
    //   } else {
    //     handleNavToLoginOrMultipleUsersAccount();
    //   } */
    // } else {
    //   handleNavToLoginOrMultipleUsersAccount();
    // }
  }

  Future<void> logout() async {}
}

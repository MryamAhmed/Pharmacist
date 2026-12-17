import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/modules/settings/views/logout_bottom_sheet.dart';

import '../../../routes/app_pages.dart';

class SettingsController extends GetxController {
  bool showNotifications = true;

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

  void switchNotifications(bool value) {
    showNotifications = value;
    update([GetBuilderIDs.switchNotifications]);
  }

  void navigateToChangePassword() {
    Get.toNamed(Routes.CHANGE_PASSWORD);
  }

  void onTapLogout() {
    Get.bottomSheet(const LogoutBottomSheet());
  }

  void confirmLogout() {
    Get.find<AuthService>().logout(); // AuthService
  }

  void onTapCancel() {
    Get.back();
  }
}

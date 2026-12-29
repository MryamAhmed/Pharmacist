import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/reminder_notification_service.dart';
import 'package:job_finder/app/modules/settings/views/logout_bottom_sheet.dart';

import '../../../routes/app_pages.dart';

class SettingsController extends GetxController {
  bool showNotifications = true;

  final ReminderNotificationService reminderService;

  SettingsController({ReminderNotificationService? reminderServiceTest})
    : reminderService =
          reminderServiceTest ?? Get.find<ReminderNotificationService>();

  @override
  void onInit() {
    super.onInit();
    loadNotificationsSetting();
  }

  Future<void> loadNotificationsSetting() async {
    showNotifications =
        await reminderService.isEnabled() && await reminderService.isAllowed();
    update([GetBuilderIDs.switchNotifications]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> switchNotifications(bool value) async {
    showNotifications = value;
    update([GetBuilderIDs.switchNotifications]);
    await reminderService.setEnabled(value);
    if (value && !await reminderService.isAllowed()) {
      showNotifications = false;
      update([GetBuilderIDs.switchNotifications]);
      showCustomSnackBar(title: LocalKeys.kNotificationsBlocked.tr);
    }
  }

  void navigateToTerms() {
    Get.toNamed(Routes.TERMS);
  }

  void navigateToPrivacyPolicy() {
    Get.toNamed(Routes.PRIVACY_POLICY);
  }

  void navigateToSupport() {
    Get.toNamed(Routes.SUPPORT);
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

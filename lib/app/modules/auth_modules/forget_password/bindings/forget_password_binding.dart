import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/forget_password_provider.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/confirm_otp_controller.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/reset_password_controller.dart';

import '../controllers/forget_password_controller.dart';

class ForgetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgetPasswordProvider>(() => ForgetPasswordProvider());
    Get.lazyPut<ForgetPasswordController>(() => ForgetPasswordController());
    Get.lazyPut<ConfirmOtpController>(() => ConfirmOtpController());
    Get.lazyPut<ResetPasswordController>(() => ResetPasswordController());
  }
}

import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';

import '../controllers/edit_certificates_controller.dart';

class EditCertificatesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProvider>(() => ProfileProvider());
    Get.lazyPut<EditCertificatesController>(() => EditCertificatesController());
  }
}

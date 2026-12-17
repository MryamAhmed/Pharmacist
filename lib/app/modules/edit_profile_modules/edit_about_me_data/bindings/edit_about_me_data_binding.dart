import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';

import '../controllers/edit_about_me_data_controller.dart';

class EditAboutMeDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProvider>(() => ProfileProvider());
    Get.lazyPut<EditAboutMeDataController>(() => EditAboutMeDataController());
  }
}

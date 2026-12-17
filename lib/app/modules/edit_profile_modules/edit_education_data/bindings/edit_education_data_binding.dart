import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/education_provider.dart';

import '../controllers/edit_education_data_controller.dart';

class EditEducationDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EducationProvider>(() => EducationProvider());
    Get.lazyPut<EditEducationDataController>(
      () => EditEducationDataController(),
    );
  }
}

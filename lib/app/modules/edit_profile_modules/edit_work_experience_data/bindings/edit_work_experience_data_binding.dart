import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';

import '../controllers/edit_work_experience_data_controller.dart';

class EditWorkExperienceDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobExperienceProvider>(() => JobExperienceProvider());
    Get.lazyPut<EditWorkExperienceDataController>(
      () => EditWorkExperienceDataController(),
    );
  }
}

import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/education_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/experience_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/profile_details_controller.dart';

import '../../../data/providers/education_provider.dart';
import '../../../data/providers/job_experience_provider.dart';
import '../controllers/complete_user_date_controller.dart';

class CompleteUserDateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProvider>(() => ProfileProvider());
    Get.lazyPut<EducationProvider>(() => EducationProvider());
    Get.lazyPut<JobExperienceProvider>(() => JobExperienceProvider());
    Get.lazyPut<ProfileDetailsController>(() => ProfileDetailsController());
    Get.lazyPut<EducationDetailsController>(() => EducationDetailsController());
    Get.lazyPut<ExperienceDetailsController>(
      () => ExperienceDetailsController(),
    );
    Get.lazyPut<CompleteUserDateController>(() => CompleteUserDateController());
  }
}

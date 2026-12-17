import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/job_details_provider.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';

import '../controllers/job_details_controller.dart';

class JobDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobDetailsProvider>(() => JobDetailsProvider());
    Get.lazyPut<JobsProvider>(() => JobsProvider());
    Get.lazyPut<JobDetailsController>(() => JobDetailsController());
  }
}

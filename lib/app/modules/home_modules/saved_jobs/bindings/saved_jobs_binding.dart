import 'package:get/get.dart';

import '../../../../data/providers/jobs_provider.dart';
import '../controllers/saved_jobs_controller.dart';

class SavedJobsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobsProvider>(() => JobsProvider());
    Get.lazyPut<SavedJobsController>(() => SavedJobsController(), fenix: true);
  }
}

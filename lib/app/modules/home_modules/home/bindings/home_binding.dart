import 'package:get/get.dart';

import '../../../../data/providers/jobs_provider.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobsProvider>(() => JobsProvider());
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
  }
}

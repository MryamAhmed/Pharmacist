import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';
import 'package:job_finder/app/data/providers/lookups_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/set_filter_controller.dart';

import '../../../../data/providers/auth_provider.dart';
import '../controllers/job_search_controller.dart';

class JobSearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthProvider>(() => AuthProvider());

    Get.lazyPut<ProfileProvider>(() => ProfileProvider(), fenix: true);
    Get.lazyPut<LookupsProvider>(() => LookupsProvider(), fenix: true);
    Get.lazyPut<JobsProvider>(() => JobsProvider(), fenix: true);

    Get.lazyPut<SetFilterController>(() => SetFilterController(), fenix: true);
    Get.lazyPut<JobSearchController>(() => JobSearchController(), fenix: true);
  }
}

import 'package:get/get.dart';
import 'package:job_finder/app/data/providers/skills_provider.dart';

import '../controllers/edit_skills_controller.dart';

class EditSkillsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SkillsProvider>(() => SkillsProvider());
    Get.lazyPut<EditSkillsController>(() => EditSkillsController());
  }
}

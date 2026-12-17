import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/home_modules/home/views/home_view.dart';
import 'package:job_finder/app/modules/home_modules/job_search/views/job_search_view.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/profile_view.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../saved_jobs/views/saved_jobs_view.dart';

class AppNavigationController extends GetxController {
  int selectedIndex = 0;
  late List<Widget> pages;
  @override
  void onInit() {
    super.onInit();

    pages = [
      const HomeView(),
      const SavedJobsView(),
      const JobSearchView(),
      Container(),
      const ProfileView(),
    ];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void onTabSelected(int index) {
    selectedIndex = index;
    update([GetBuilderIDs.homeBottomNav]);
  }
}

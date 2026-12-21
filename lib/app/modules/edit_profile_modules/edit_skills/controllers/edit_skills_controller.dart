import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/skill_model.dart';
import 'package:job_finder/app/data/providers/skills_provider.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/services/auth_service.dart';

class EditSkillsController extends GetxController {
  final skillsProvider = Get.find<SkillsProvider>();
  final AuthService authService = Get.find<AuthService>();

  List<SkillModel> skills = [];
  List<SkillModel> filteredSkills = [];
  List<SkillModel> selectedSkills = [];

  bool isLoadingGetSkills = false;
  bool isLoadingSaveSkills = false;
  bool isAddingSkill = false;

  final TextEditingController searchController = TextEditingController();

  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    setCurrentSkills();
    getSkills();
    searchController.addListener(onSearchChanged);
  }

  /// Uses the cached profile (kept fresh by Home / Profile), so the selected
  /// skills show immediately. Copied so edits don't touch the cache until saved.
  void setCurrentSkills() {
    selectedSkills = List.of(authService.profileDetailsModel?.skills ?? []);
  }

  void getSkills() async {
    try {
      isLoadingGetSkills = true;
      update([GetBuilderIDs.skillsSelector]);

      final result = await skillsProvider.getSkills();
      if (result.data != null) {
        skills = result.data!.data!;
        filteredSkills = skills;
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoadingGetSkills = false;
      update([GetBuilderIDs.skillsSelector]);
    }
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      final query = searchController.text.toLowerCase().trim();

      if (query.isEmpty) {
        filteredSkills = skills;
      } else {
        filteredSkills = skills
            .where(
              (skill) => (skill.keyword ?? "").toLowerCase().contains(query),
            )
            .toList();
      }

      update([GetBuilderIDs.skillsSelector]);
    });
  }

  void onSelectSkill(SkillModel skill) {
    if (selectedSkills.length >= 5) {
      showCustomSnackBar(title: LocalKeys.k5ItemsLimit.tr);
      return;
    }

    if (!selectedSkills.any((e) => e.id == skill.id)) {
      selectedSkills.add(skill);
    }

    searchController.clear();
    filteredSkills = skills;

    update([GetBuilderIDs.skillsSelector]);
  }

  void onRemoveSkill(SkillModel skill) {
    selectedSkills.removeWhere((e) => e.id == skill.id);
    update([GetBuilderIDs.skillsSelector]);
  }

  bool isSkillNotFound() {
    final query = searchController.text.trim().toLowerCase();

    return query.isNotEmpty &&
        !skills.any((s) => (s.keyword ?? "").toLowerCase().trim() == query);
  }

  Future<void> addSkill(String keyword) async {
    try {
      final cleanKeyword = keyword.trim();

      /// Prevent duplicates
      if (skills.any(
        (s) =>
            (s.keyword ?? "").toLowerCase().trim() ==
            cleanKeyword.toLowerCase(),
      )) {
        return;
      }

      isAddingSkill = true;
      update([GetBuilderIDs.skillsSelector]);

      final result = await skillsProvider.addSkill(
        SkillModel(keyword: cleanKeyword, id: "0"),
      );

      if (result.success && result.data != null) {
        final newSkill = result.data!;
        skills.add(newSkill);
        filteredSkills = skills;
        onSelectSkill(newSkill);
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isAddingSkill = false;
      update([GetBuilderIDs.skillsSelector]);
    }
  }

  void onTapSave() async {
    if (isLoadingSaveSkills) return;
    if (selectedSkills.isEmpty) {
      showCustomSnackBar(title: LocalKeys.k5ItemsLimit.tr);
      return;
    }
    try {
      isLoadingSaveSkills = true;
      update([GetBuilderIDs.skillsSaveButton]);
      final result = await skillsProvider.updateSkills(
        skillsList: selectedSkills,
      );

      if (result.success) {
        Get.back(result: true);
      }
      showCustomSnackBar(title: result.message, isError: !result.success);
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      isLoadingSaveSkills = false;
      update([GetBuilderIDs.skillsSaveButton]);
    }
  }

  @override
  void onClose() {
    searchController.removeListener(onSearchChanged);
    searchController.dispose();
    _debounce?.cancel();
    super.onClose();
  }
}

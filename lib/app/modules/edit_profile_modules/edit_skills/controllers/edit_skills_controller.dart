import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/utliz/custom_snackbar.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/skill_model.dart';
import 'package:job_finder/app/data/providers/skills_provider.dart';

import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../data/services/auth_service.dart';
import '../../shared/profile_editor.dart';

class EditSkillsController extends GetxController with ProfileEditorMixin {
  final skillsProvider = Get.find<SkillsProvider>();
  @override
  final AuthService authService = Get.find<AuthService>();

  List<SkillModel> skills = [];
  List<SkillModel> filteredSkills = [];
  List<SkillModel> selectedSkills = [];

  bool isLoadingGetSkills = false;
  bool skillsFailed = false;
  bool isAddingSkill = false;

  final TextEditingController searchController = TextEditingController();

  Timer? _debounce;

  @override
  String get saveButtonId => GetBuilderIDs.skillsSaveButton;

  @override
  Object? get formValues =>
      selectedSkills.map((e) => e.id ?? '').toList()..sort();

  @override
  Future<bool> loadForm() async {
    setCurrentSkills();
    update([GetBuilderIDs.skillsSelector]);
    return true;
  }

  @override
  void onInit() {
    super.onInit();
    initEditor();
    getSkills();
    searchController.addListener(onSearchChanged);
  }

  /// Uses the cached profile (kept fresh by Home / Profile), so the selected
  /// skills show immediately. Copied so edits don't touch the cache until saved.
  void setCurrentSkills() {
    selectedSkills = List.of(authService.profileDetailsModel?.skills ?? []);
  }

  Future<void> getSkills() async {
    try {
      isLoadingGetSkills = true;
      skillsFailed = false;
      update([GetBuilderIDs.skillsSelector]);

      final result = await skillsProvider.getSkills();
      if (result.data != null) {
        skills = result.data!.data ?? [];
        filteredSkills = skills;
      } else {
        skillsFailed = true;
      }
    } catch (e) {
      log(e.toString());
      skillsFailed = true;
    } finally {
      isLoadingGetSkills = false;
      if (!isClosed) update([GetBuilderIDs.skillsSelector]);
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
    // Without the list we cannot tell whether the skill already exists.
    if (isAddingSkill || isLoadingGetSkills || skillsFailed) return;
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
      } else {
        showCustomSnackBar(
          title: result.message.isEmpty
              ? LocalKeys.kSomethingWentWrong.tr
              : result.message,
        );
      }
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    } finally {
      isAddingSkill = false;
      update([GetBuilderIDs.skillsSelector]);
    }
  }

  Future<void> onTapSave() async {
    if (!canSave) return;
    if (selectedSkills.isEmpty) {
      showCustomSnackBar(title: LocalKeys.kSelectAtLeastOneSkill.tr);
      return;
    }
    await runSave(
      () => skillsProvider.updateSkills(skillsList: selectedSkills),
    );
  }

  @override
  void onClose() {
    searchController.removeListener(onSearchChanged);
    searchController.dispose();
    _debounce?.cancel();
    super.onClose();
  }
}

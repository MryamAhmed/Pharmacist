import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

import '../../core/values/app_constants.dart';
import '../../core/values/localization/app_translations.dart';
import '../../core/values/localization/get_builder_ids.dart';
import '../../core/values/secure_storage_constant.dart';
import '../../core/widgets/language/language_bottom_sheet_widget.dart';
import '../models/language_model.dart';
import 'secure_storage_service.dart';

class LanguageService extends GetxController {
  final SecureStorageService _secureStorage;
  String _currentLanguage = AppConstants.englishLanguageCode;

  String get currentLanguage => _currentLanguage;

  LanguageService({SecureStorageService? secureStorageServiceTest})
    : _secureStorage =
          secureStorageServiceTest ?? Get.find<SecureStorageService>();

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final savedLanguage = await _secureStorage.readFromStorage(
        SecureStorageConstant.selectedLanguage,
      );
      log("savedLanguage: $savedLanguage");
      if (savedLanguage != null && savedLanguage.isNotEmpty) {
        _currentLanguage = savedLanguage;
        _updateLocale(savedLanguage);
      } else {
        final finalLanguageCode = AppTranslations.fallbackLocale.languageCode;

        _currentLanguage = finalLanguageCode;
        await _saveLanguage(finalLanguageCode);
        _updateLocale(finalLanguageCode);
      }
    } catch (e) {
      _currentLanguage = AppTranslations.fallbackLocale.languageCode;
      _updateLocale(_currentLanguage);
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    try {
      final isSupported = AppTranslations.supportedLocales.any(
        (locale) => locale.languageCode == languageCode,
      );
      if (!isSupported) {
        throw Exception('Unsupported language: $languageCode');
      }

      _currentLanguage = languageCode;

      await _saveLanguage(languageCode);
      _updateLocale(languageCode);
    } catch (e) {
      _updateLocale(_currentLanguage);
      rethrow;
    }
  }

  /// Save language code to secure storage
  Future<void> _saveLanguage(String languageCode) async {
    await _secureStorage.writeToStorage(
      SecureStorageConstant.selectedLanguage,
      languageCode,
    );
  }

  void _updateLocale(String languageCode) {
    final locale = Locale(languageCode);
    // During widget tests, calling updateLocale can trigger a warm-up frame
    // assertion. In test mode, set the locale directly instead.
    if (Get.testMode) {
      Get.locale = locale;
    } else {
      Get.updateLocale(locale);
    }
    update([GetBuilderIDs.languageService]);
  }

  Locale get currentLocale {
    return Locale(_currentLanguage);
  }

  bool isLanguageSelected(String languageCode) {
    return _currentLanguage == languageCode;
  }

  String get currentLanguageName {
    final language = AppConstants.languages.firstWhere(
      (lang) => lang.languageCode == _currentLanguage,
      orElse: () => AppConstants.languages.first,
    );
    return language.languageName;
  }

  Locale get fallbackLocale => AppTranslations.fallbackLocale;

  List<Locale> get supportedLocales => AppTranslations.supportedLocales;

  Future<void> resetToDefault() async {
    await changeLanguage(AppTranslations.fallbackLocale.languageCode);
  }

  LanguageModel? getLanguageByCode(String languageCode) {
    try {
      return AppConstants.languages.firstWhere(
        (lang) => lang.languageCode == languageCode,
      );
    } catch (e) {
      return null;
    }
  }

  LanguageModel get getCurrentLanguage {
    return AppConstants.languages.firstWhere(
      (lang) => lang.languageCode == _currentLanguage,
      orElse: () => AppConstants.languages.first,
    );
  }

  /// Get all available languages
  List<LanguageModel> get availableLanguages => AppConstants.languages;

  /// Check if language service is properly initialized
  bool get isInitialized => _currentLanguage.isNotEmpty;

  Future<void> openLanguageBottomSheet() async {
    Get.bottomSheet(const LanguageBottomSheetWidget());
  }

  void closeLanguageBottomSheet() {
    Get.back();
  }

  void onLanguageTap(String languageCode) async {
    await changeLanguage(languageCode);
    Get.back();
  }

  String getTextDirection() {
    return intl.Bidi.isRtlLanguage(_currentLanguage) ? 'rtl' : 'ltr';
  }
}

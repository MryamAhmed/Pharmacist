import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../data/services/language_service.dart';
import '../values/localization/app_translations.dart';

class DateFormatter {
  /// Format a date string according to the specified style  (YYYY-MM-DD)
  static String formatDate(DateTime date) {
    try {
      // Define the desired format
      final DateFormat formatter = DateFormat('yyyy-MM-dd');

      // Format the DateTime
      final String formattedDate = formatter.format(date);
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  /// Format a date string according to the specified style  (MMMM yyyy)
  static String formatDateToMonth(DateTime date) {
    try {
      // Always use Arabic locale for month names as requested
      final DateFormat formatter = DateFormat(
        'MMMM yyyy',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  /// Format a date string according to the specified style  (MMM yyyy)
  static String formatDateToMMMYYYY(DateTime date) {
    try {
      // Always use Arabic locale for month names as requested
      final DateFormat formatter = DateFormat(
        'MMM yyyy',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  /// Format a date string according to the specified style  (yyyy-mm)
  static String formatDateToYYYYMM(DateTime date) {
    try {
      final DateFormat formatter = DateFormat('yyyy-MM');
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  static String formatStringDate(String? stringDate) {
    if (stringDate == null) return '';
    try {
      final DateTime? date = DateTime.tryParse(stringDate);
      // Define the desired format
      final DateFormat formatter = DateFormat('yyyy-MM-dd');
      if (date == null) return '';
      // Format the DateTime
      final String formattedDate = formatter.format(date);
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  static String formatTimeToArabic12h(String time24h) {
    DateTime? time;
    try {
      if (time24h.trim().isEmpty) return '';
      try {
        time = DateFormat('HH:mm').parseStrict(time24h.trim());
      } catch (e) {
        time = DateFormat('HH:mm').parse(time24h.trim());
      }
      final locale = Get.locale;
      final String localeName =
          locale?.languageCode ?? AppTranslations.fallbackLocale.languageCode;
      final format = DateFormat('h:mm').format(time);
      final meridiemIndicator = DateFormat('a', localeName).format(time);
      return format + ' ' + meridiemIndicator;
    } catch (e) {
      return '';
    }
  }

  /// Convert an ISO date string (e.g. "2023-08-09") to Arabic long format (e.g. "18 مايو ,2025").
  static String formatStringDateToArabicLong(String? stringDate) {
    if (stringDate == null || stringDate.trim().isEmpty) return '';
    try {
      final DateTime? date = DateTime.tryParse(stringDate.trim());
      if (date == null) return '';
      // Always use Arabic locale for month names as requested
      final DateFormat formatter = DateFormat(
        'd MMMM ,yyyy',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  /// Convert an ISO date string to Arabic long format (e.g. "الاحد, 2024-04-11").
  static String formatStringDateToArabicLongWithDay(String? stringDate) {
    if (stringDate == null || stringDate.trim().isEmpty) return '';
    try {
      final DateTime? date = DateTime.tryParse(stringDate.trim());
      if (date == null) return '';
      // Always use Arabic locale for month names as requested
      final DateFormat formatter = DateFormat(
        'EEEE, d MMMM ,yyyy',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  static bool checkIfPeriodIsOver(String? startAt, String? endAt) {
    if (startAt == null || startAt.isEmpty || endAt == null || endAt.isEmpty) {
      return false;
    }
    try {
      final DateTime now = DateTime.now();
      final DateTime parsedStart = parseHHmm(startAt);
      final DateTime parsedEnd = parseHHmm(endAt);

      final DateTime todayStart = DateTime(
        now.year,
        now.month,
        now.day,
        parsedStart.hour,
        parsedStart.minute,
      );
      final DateTime todayEndBase = DateTime(
        now.year,
        now.month,
        now.day,
        parsedEnd.hour,
        parsedEnd.minute,
      );

      // Handle overnight sessions (end before start -> next day)
      final DateTime todayEnd = todayEndBase.isBefore(todayStart)
          ? todayEndBase.add(const Duration(days: 1))
          : todayEndBase;

      final bool isAfterStart = !now.isBefore(todayStart);
      final bool isBeforeEnd = !now.isAfter(todayEnd);
      return isAfterStart && isBeforeEnd;
    } catch (e) {
      return false;
    }
  }

  static DateTime parseHHmm(String input) {
    try {
      return DateFormat('HH:mm').parseStrict(input);
    } catch (_) {
      return DateFormat('HH:mm').parse(input);
    }
  }
}

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';

import '../../data/services/language_service.dart';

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

  /// Format a date string according to the specified style  (MMM yyyy)
  static String formatDateToMMMYYYY({DateTime? date, String? stringDate}) {
    try {
      if (date == null && stringDate == null) return '';
      if (date == null && stringDate != null) {
        date = DateTime.tryParse(stringDate.trim());
      }
      if (date == null) return '';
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

  static String formatDateTodMMMM(DateTime date) {
    try {
      // Always use Arabic locale for month names as requested
      final DateFormat formatter = DateFormat(
        'd MMMM',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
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

  /// Convert an ISO date string (e.g. "2023-08-09") to long format (e.g. "18 May, 2023").
  static String formatStringDateLong({DateTime? date, String? stringDate}) {
    if (date == null && stringDate == null) return '';
    try {
      if (date == null && stringDate != null) {
        date = DateTime.tryParse(stringDate.trim());
      }
      if (date == null) return '';
      final DateFormat formatter = DateFormat(
        'd MMMM, yyyy',
        Get.find<LanguageService>().currentLocale.languageCode,
      );
      return formatter.format(date);
    } catch (e) {
      return '';
    }
  }

  static String formatTimeAgo(String? dateString) {
    if (dateString == null || dateString.isEmpty) return "";

    final dateTime = DateTime.tryParse(dateString)?.toLocal();

    if (dateTime == null) return "";
    final now = DateTime.now();

    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return LocalKeys.kJustNow.tr;
    }

    if (difference.inMinutes < 60) {
      final unit = difference.inMinutes == 1
          ? LocalKeys.kMinAgo
          : LocalKeys.kMinsAgo;
      return "${difference.inMinutes} ${unit.tr}";
    }

    if (difference.inHours < 24) {
      final unit = difference.inHours == 1
          ? LocalKeys.kHourAgo
          : LocalKeys.kHoursAgo;
      return "${difference.inHours} ${unit.tr}";
    }

    final dayAndMonth = DateFormatter.formatDateTodMMMM(dateTime);
    return dateTime.year == now.year
        ? dayAndMonth
        : "$dayAndMonth ${dateTime.year}";
  }

  static String getYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return "";
    final dateTime = DateTime.tryParse(dateString)?.toLocal();
    if (dateTime == null) return "";
    return dateTime.year.toString();
  }
}

import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../core/values/localization/local_keys.dart';

class DailyReminder {
  const DailyReminder({
    required this.id,
    required this.hour,
    required this.titleKey,
    required this.bodyKey,
  });

  final int id;

  /// Hour of the day in the device's local time.
  final int hour;
  final String titleKey;
  final String bodyKey;
}

/// Local "come back and find a job" reminders, three times a day.
///
/// Tapping one only opens the app, which is the platform default, so no tap
/// handler is registered.
class ReminderNotificationService extends GetxService {
  static const List<DailyReminder> reminders = [
    DailyReminder(
      id: 101,
      hour: 9,
      titleKey: LocalKeys.kMorningReminderTitle,
      bodyKey: LocalKeys.kMorningReminderBody,
    ),
    DailyReminder(
      id: 102,
      hour: 15,
      titleKey: LocalKeys.kAfternoonReminderTitle,
      bodyKey: LocalKeys.kAfternoonReminderBody,
    ),
    DailyReminder(
      id: 103,
      hour: 21,
      titleKey: LocalKeys.kEveningReminderTitle,
      bodyKey: LocalKeys.kEveningReminderBody,
    ),
  ];

  static const String enabledKey = 'remindersEnabled';
  static const String _askedExactKey = 'remindersAskedExactAlarm';
  static const String signedOutKey = 'remindersSignedOut';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// The next time the clock reads [hour]:00 after [now], in [now]'s zone.
  static tz.TZDateTime nextInstanceOf(int hour, tz.TZDateTime now) {
    final today = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      hour,
    );
    if (today.isAfter(now)) return today;
    return tz.TZDateTime(now.location, now.year, now.month, now.day + 1, hour);
  }

  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(enabledKey) ?? true;
  }

  Future<void> setEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(enabledKey, value);
    // Turning reminders on again is a good moment to offer exact timing again.
    if (value) await prefs.remove(_askedExactKey);
    await sync();
  }

  /// Stops the reminders until [resume], keeping the user's own setting.
  Future<void> pause() => _setSignedOut(true);

  /// Brings the reminders back after a login.
  Future<void> resume() => _setSignedOut(false);

  Future<void> _setSignedOut(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(signedOutKey, value);
      await sync();
    } catch (e) {
      log('Reminder notifications: $e');
    }
  }

  /// False only when the system says this app may not show notifications.
  Future<bool> isAllowed() async {
    try {
      final android = await _android?.areNotificationsEnabled();
      if (android != null) return android;
      final ios = await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.checkPermissions();
      return ios?.isEnabled ?? true;
    } catch (e) {
      log('Reminder notifications: $e');
      return true;
    }
  }

  /// Schedules or cancels the reminders to match the saved setting.
  ///
  /// Asks for the notification permission, then once for Android's "Alarms &
  /// reminders" access. Without that access the reminders are still scheduled,
  /// but Android may show them up to an hour late.
  Future<void> sync() async {
    try {
      await _initialize();
      final prefs = await SharedPreferences.getInstance();
      if (!await isEnabled() || (prefs.getBool(signedOutKey) ?? false)) {
        for (final reminder in reminders) {
          await _plugin.cancel(id: reminder.id);
        }
        return;
      }
      final bool canNotify = await _requestPermission();
      // Null outside Android, where the schedule mode is ignored.
      final bool isExact =
          await _android?.canScheduleExactNotifications() ?? true;
      // Schedule first, so reminders exist even if the user never comes back
      // from the system settings screen.
      await _scheduleAll(exact: isExact);
      if (canNotify && !isExact && await _requestExactAlarms()) {
        await _scheduleAll(exact: true);
      }
    } catch (e) {
      // A reminder failure must never stop the app from working.
      log('Reminder notifications: $e');
    }
  }

  Future<void> _initialize() async {
    tz_data.initializeTimeZones();
    final timeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZone.identifier));
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  /// Returns false only when Android says notifications are blocked.
  Future<bool> _requestPermission() async {
    final bool? allowed = await _android?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    return allowed ?? true;
  }

  /// Opens the system settings screen the first time only. Returns whether
  /// exact alarms are allowed when the user comes back.
  Future<bool> _requestExactAlarms() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_askedExactKey) ?? false) return false;
    await prefs.setBool(_askedExactKey, true);
    return await _android?.requestExactAlarmsPermission() ?? false;
  }

  Future<void> _scheduleAll({required bool exact}) async {
    final now = tz.TZDateTime.now(tz.local);
    for (final reminder in reminders) {
      await _schedule(reminder, now, exact: exact);
    }
  }

  Future<void> _schedule(
    DailyReminder reminder,
    tz.TZDateTime now, {
    required bool exact,
  }) {
    return _plugin.zonedSchedule(
      id: reminder.id,
      title: reminder.titleKey.tr,
      body: reminder.bodyKey.tr,
      scheduledDate: nextInstanceOf(reminder.hour, now),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'job_reminders',
          'Job reminders',
          channelDescription: 'Daily reminders to check new jobs',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}

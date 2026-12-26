import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'reminder_notification_service.dart';

/// Stands in for the Android side of the notification plugin.
class _FakeAndroid {
  bool exactAllowed = false;
  bool grantsExactWhenAsked = false;
  int exactRequests = 0;

  /// The schedule mode each reminder id was last scheduled with.
  final Map<int, String> modes = {};

  Future<Object?> handle(MethodCall call) async {
    switch (call.method) {
      case 'canScheduleExactNotifications':
        return exactAllowed;
      case 'requestExactAlarmsPermission':
        exactRequests++;
        return exactAllowed = grantsExactWhenAsked;
      case 'zonedSchedule':
        final args = call.arguments as Map;
        final specifics = args['platformSpecifics'] as Map;
        modes[args['id'] as int] = specifics['scheduleMode'] as String;
        return null;
      case 'initialize':
      case 'requestNotificationsPermission':
        return true;
      default:
        return null;
    }
  }
}

const _reminders = [
  DailyReminder(id: 101, hour: 9, title: 'a', body: 'a'),
  DailyReminder(id: 102, hour: 15, title: 'b', body: 'b'),
  DailyReminder(id: 103, hour: 21, title: 'c', body: 'c'),
];

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const notifications = MethodChannel(
    'dexterous.com/flutter/local_notifications',
  );
  const timeZone = MethodChannel('flutter_timezone');
  const exact = 'exactAllowWhileIdle';
  const inexact = 'inexactAllowWhileIdle';
  late _FakeAndroid android;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    SharedPreferences.setMockInitialValues({});
    android = _FakeAndroid();
    binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(notifications, android.handle)
      ..setMockMethodCallHandler(timeZone, (_) async => 'Africa/Cairo');
  });

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('uses exact alarms when they are already allowed', () async {
    android.exactAllowed = true;

    await ReminderNotificationService(_reminders).sync();

    expect(android.modes, {101: exact, 102: exact, 103: exact});
    expect(android.exactRequests, 0);
  });

  test('switches to exact alarms once the user allows them', () async {
    android.grantsExactWhenAsked = true;

    await ReminderNotificationService(_reminders).sync();

    expect(android.modes, {101: exact, 102: exact, 103: exact});
    expect(android.exactRequests, 1);
  });

  test('keeps inexact reminders and asks only once when refused', () async {
    await ReminderNotificationService(_reminders).sync();
    await ReminderNotificationService(_reminders).sync();

    expect(android.modes, {101: inexact, 102: inexact, 103: inexact});
    expect(android.exactRequests, 1);
  });

  test('asks again when the user turns reminders back on', () async {
    final service = ReminderNotificationService(_reminders);
    await service.sync();

    await service.setEnabled(false);
    await service.setEnabled(true);

    expect(android.exactRequests, 2);
  });
}

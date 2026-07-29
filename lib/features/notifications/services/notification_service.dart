import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:islamic_app/features/notifications/services/custom_reminder_scheduler.dart';
import 'package:islamic_app/features/notifications/services/prayer_notification_scheduler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(initSettings);

    if (Platform.isAndroid) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

      final bool? granted = await androidPlugin?.requestNotificationsPermission();

      debugPrint(
        'إذن الإشعارات: ${granted == true ? "ممنوح" : granted == false ? "مرفوض" : "غير محدد"}',
      );
    }

   
  }

  static Future<void> schedulePrayerNotifications({
    required String fajr,
    required String sunrise,
    required String dhuhr,
    required String asr,
    required String maghrib,
    required String isha,
  }) =>
      PrayerNotificationScheduler.schedule(
        fajr: fajr,
        sunrise: sunrise,
        dhuhr: dhuhr,
        asr: asr,
        maghrib: maghrib,
        isha: isha,
      );

  static Future<void> cancelPrayerNotifications() =>
      PrayerNotificationScheduler.cancel();
  static Future<void> scheduleCustomReminder({
    required int id,
    required String title,
    required int hour,
    required int minute,
    required bool isDaily,
  }) =>
      CustomReminderScheduler.schedule(
        id: id,
        title: title,
        hour: hour,
        minute: minute,
        isDaily: isDaily,
      );

  static Future<void> cancelReminder(int id) =>
      CustomReminderScheduler.cancel(id);

  static Future<void> cancelAllReminders() =>
      CustomReminderScheduler.cancelAll();
}
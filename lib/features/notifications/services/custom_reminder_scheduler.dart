import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:islamic_app/features/notifications/services/notification_details_helper.dart';
import 'package:islamic_app/features/notifications/services/time_parser.dart';

class CustomReminderScheduler {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> schedule({
    required int id,
    required String title,
    required int hour,
    required int minute,
    required bool isDaily,
  }) async {
    final scheduledTime = TimeParser.nextInstanceOfTime(hour, minute);

    await _plugin.zonedSchedule(
      id,
      ' $title',
      '',
      scheduledTime,
      NotificationDetailsHelper.details(channelId: 'reminders'),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: isDaily ? DateTimeComponents.time : null,
    );
  }

  static Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }

  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }
}
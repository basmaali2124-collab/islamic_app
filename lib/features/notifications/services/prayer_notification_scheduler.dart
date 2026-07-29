import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:islamic_app/features/notifications/services/notification_details_helper.dart';
import 'package:islamic_app/features/notifications/services/time_parser.dart';

class PrayerNotificationScheduler {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> schedule({
    required String fajr,
    required String sunrise,
    required String dhuhr,
    required String asr,
    required String maghrib,
    required String isha,
  }) async {
    await cancel();

    final prayers = [
      {'id': 1, 'name': 'الفجر',  'emoji': '🌙', 'time': fajr},
      {'id': 2, 'name': 'الشروق', 'emoji': '🌅', 'time': sunrise},
      {'id': 3, 'name': 'الظهر',  'emoji': '☀️', 'time': dhuhr},
      {'id': 4, 'name': 'العصر',  'emoji': '🌤', 'time': asr},
      {'id': 5, 'name': 'المغرب', 'emoji': '🌇', 'time': maghrib},
      {'id': 6, 'name': 'العشاء', 'emoji': '🌙', 'time': isha},
    ];

    for (final prayer in prayers) {
      final time = TimeParser.parse(prayer['time'] as String);
      if (time != null) {
        await _plugin.zonedSchedule(
          prayer['id'] as int,
          '${prayer['emoji']} حان وقت صلاة ${prayer['name']}',
          'لا تفوت صلاتك',
          time,
          NotificationDetailsHelper.details(channelId: 'prayer'),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    }
  }

  static Future<void> cancel() async {
    for (int i = 1; i <= 6; i++) {
      await _plugin.cancel(i);
    }
  }
}
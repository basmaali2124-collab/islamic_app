import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationDetailsHelper {
  static NotificationDetails details({String channelId = 'general'}) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelId == 'prayer' ? 'أوقات الصلاة' : 'تذكيرات مخصصة',
        channelDescription: channelId == 'prayer'
            ? 'إشعارات أوقات الصلاة'
            : 'تذكيراتك الشخصية',
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
      ),
    );
  }
}
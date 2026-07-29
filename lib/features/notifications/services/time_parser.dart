import 'package:flutter/foundation.dart' show debugPrint;
import 'package:timezone/timezone.dart' as tz;

class TimeParser {
  static tz.TZDateTime? parse(String timeStr) {
    try {
      final clean = timeStr.replaceAll(RegExp(r'[^\d:]'), '');
      final parts = clean.split(':');
      if (parts.length != 2) return null;

      int hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      if (timeStr.contains('م') || timeStr.contains('PM')) {
        if (hour != 12) hour += 12;
      } else if (timeStr.contains('ص') || timeStr.contains('AM')) {
        if (hour == 12) hour = 0;
      }

      return nextInstanceOfTime(hour, minute);
    } catch (_) {
      debugPrint('خطأ في تحليل الوقت: $timeStr');
      return null;
    }
  }

  static tz.TZDateTime nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
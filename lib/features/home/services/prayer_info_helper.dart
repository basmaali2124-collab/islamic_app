import 'package:flutter/material.dart';
import 'package:islamic_app/features/prayer_time/models/prayer_model.dart';

class PrayerInfoHelper {
  static Map<String, String> getNextPrayerInfo(PrayerModel data) {
    final now = TimeOfDay.now();
    final prayers = [
      {'name': 'Fajr',    'time': data.fajr},
      {'name': 'Sunrise', 'time': data.sunrise},
      {'name': 'Dhuhr',   'time': data.dhuhr},
      {'name': 'Asr',     'time': data.asr},
      {'name': 'Maghrib', 'time': data.maghrib},
      {'name': 'Isha',    'time': data.isha},
    ];

    for (final prayer in prayers) {
      final parts = prayer['time']!.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1].split(' ')[0]);
      if (hour > now.hour || (hour == now.hour && minute > now.minute)) {
        return {
          'name': prayer['name']!,
          'time': prayer['time']!,
          'remaining': _calcRemaining(hour, minute, now),
        };
      }
    }

    return {
      'name': 'Fajr',
      'time': data.fajr,
      'remaining': 'Tomorrow',
    };
  }

  static String _calcRemaining(int targetHour, int targetMin, TimeOfDay now) {
    final totalNow = now.hour * 60 + now.minute;
    final totalTarget = targetHour * 60 + targetMin;
    final diff = totalTarget - totalNow;
    if (diff <= 0) return 'Now';
    final h = diff ~/ 60;
    final m = diff % 60;
    if (h > 0) return 'Remaining ${h}h ${m}min';
    return 'Remaining $m min';
  }
}
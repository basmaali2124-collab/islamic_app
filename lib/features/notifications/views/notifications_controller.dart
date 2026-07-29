import 'package:flutter/material.dart';
import 'package:islamic_app/features/notifications/models/reminder_model.dart';
import 'package:islamic_app/features/notifications/services/notification_service.dart';
import 'package:islamic_app/features/notifications/services/prayer_toggle_hive_service.dart';
import 'package:islamic_app/features/notifications/services/reminders_hive_service.dart';
import 'package:islamic_app/features/prayer_time/services/pray_time_service.dart';

class NotificationsController extends ChangeNotifier {
  List<ReminderModel> reminders = [];

  Map<String, bool> prayerToggles = {
    'Fajr':    PrayerTogglesHiveService.getToggle('Fajr'),
    'Sunrise': PrayerTogglesHiveService.getToggle('Sunrise'),
    'Dhuhr':   PrayerTogglesHiveService.getToggle('Dhuhr'),
    'Asr':     PrayerTogglesHiveService.getToggle('Asr'),
    'Maghrib': PrayerTogglesHiveService.getToggle('Maghrib'),
    'Isha':    PrayerTogglesHiveService.getToggle('Isha'),
  };

  final Map<String, String> prayerEmojis = {
    'Fajr':    '🌙',
    'Sunrise': '🌅',
    'Dhuhr':   '☀️',
    'Asr':     '🌤',
    'Maghrib': '🌇',
    'Isha':    '🌙',
  };

  NotificationsController() {
    reminders = RemindersHiveService.getAll();
    _rescheduleIfNeeded();
  }


  Future<void> _rescheduleIfNeeded() async {
    if (PrayerTogglesHiveService.hasSavedTimes()) {
      await _scheduleEnabledPrayers(PrayerTogglesHiveService.getPrayerTimes());
    } else {
      await _fetchAndSaveTimes();
    }
  }

  Future<void> _fetchAndSaveTimes() async {
    try {
      final data = await PrayerService().featchPrayerTime();
      await PrayerTogglesHiveService.savePrayerTimes(
        fajr:    data.fajr,
        sunrise: data.sunrise,
        dhuhr:   data.dhuhr,
        asr:     data.asr,
        maghrib: data.maghrib,
        isha:    data.isha,
      );
      await _scheduleEnabledPrayers(PrayerTogglesHiveService.getPrayerTimes());
    } catch (_) {}
  }

  Future<void> _scheduleEnabledPrayers(Map<String, String?> times) async {
    await NotificationService.cancelPrayerNotifications();
    final anyEnabled = prayerToggles.values.any((v) => v);
    if (!anyEnabled) return;

    await NotificationService.schedulePrayerNotifications(
      fajr:    prayerToggles['Fajr']!    ? (times['fajr']    ?? '') : '',
      sunrise: prayerToggles['Sunrise']! ? (times['sunrise'] ?? '') : '',
      dhuhr:   prayerToggles['Dhuhr']!   ? (times['dhuhr']   ?? '') : '',
      asr:     prayerToggles['Asr']!     ? (times['asr']     ?? '') : '',
      maghrib: prayerToggles['Maghrib']! ? (times['maghrib'] ?? '') : '',
      isha:    prayerToggles['Isha']!    ? (times['isha']    ?? '') : '',
    );
  }

  Future<void> onToggleChanged(String prayer, bool value) async {
    prayerToggles[prayer] = value;
    notifyListeners();
    await PrayerTogglesHiveService.saveToggle(prayer, value);
    final times = PrayerTogglesHiveService.getPrayerTimes();
    if (times['fajr'] == null) {
      await _fetchAndSaveTimes();
    } else {
      await _scheduleEnabledPrayers(times);
    }
  }


  Future<void> addReminder(String title, TimeOfDay time, bool isDaily) async {
    final id = RemindersHiveService.generateId();
    final reminder = ReminderModel(
      id: id,
      title: title,
      hour: time.hour,
      minute: time.minute,
      isDaily: isDaily,
      isActive: true,
    );
    await RemindersHiveService.save(reminder);
    await NotificationService.scheduleCustomReminder(
      id: id,
      title: title,
      hour: time.hour,
      minute: time.minute,
      isDaily: isDaily,
    );
    reminders = RemindersHiveService.getAll();
    notifyListeners();
  }

  Future<void> deleteReminder(int id) async {
    await NotificationService.cancelReminder(id);
    await RemindersHiveService.delete(id);
    reminders = RemindersHiveService.getAll();
    notifyListeners();
  }
}
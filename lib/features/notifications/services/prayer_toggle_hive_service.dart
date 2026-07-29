import 'package:hive_flutter/hive_flutter.dart';

class PrayerTogglesHiveService {
  static const String _boxName = 'prayer_toggles';

  static Future<void> openBox() async {
    await Hive.openBox<dynamic>(_boxName);
  }

  static Future<void> saveToggle(String prayer, bool value) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('toggle_$prayer', value);
  }

  static bool getToggle(String prayer, {bool defaultValue = true}) {
    final box = Hive.box<dynamic>(_boxName);
    return box.get('toggle_$prayer', defaultValue: defaultValue) as bool;
  }

  static Future<void> savePrayerTimes({
    required String fajr,
    required String sunrise,
    required String dhuhr,
    required String asr,
    required String maghrib,
    required String isha,
  }) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('time_fajr', fajr);
    await box.put('time_sunrise', sunrise);
    await box.put('time_dhuhr', dhuhr);
    await box.put('time_asr', asr);
    await box.put('time_maghrib', maghrib);
    await box.put('time_isha', isha);
  }

  static Map<String, String?> getPrayerTimes() {
    final box = Hive.box<dynamic>(_boxName);
    return {
      'fajr':    box.get('time_fajr'),
      'sunrise': box.get('time_sunrise'),
      'dhuhr':   box.get('time_dhuhr'),
      'asr':     box.get('time_asr'),
      'maghrib': box.get('time_maghrib'),
      'isha':    box.get('time_isha'),
    };
  }
  static bool hasSavedTimes() {
    final box = Hive.box<dynamic>(_boxName);
    return box.get('time_fajr') != null;
  }
}
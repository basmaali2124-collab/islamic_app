import 'package:hive_flutter/hive_flutter.dart';

class AzkarHiveService {
  static const String _boxName = 'azkar_progress';

  static Future<void> openBox() async {
    await Hive.openBox<dynamic>(_boxName);
  }

  static String _key(String type, String arabicText) {
    final short = arabicText.length > 20
        ? arabicText.substring(0, 20)
        : arabicText;
    return '${type}_$short';
  }

  static String _dateKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  static Future<void> checkAndResetIfNewDay() async {
    final box = Hive.box<dynamic>(_boxName);
    final savedDate = box.get('last_date', defaultValue: '');
    final today = _dateKey();

    if (savedDate != today) {
      await box.clear();
      await box.put('last_date', today);
    }
  }

 static int getCount(String type, String arabicText) {
    final box = Hive.box<dynamic>(_boxName);
    return box.get(_key(type, arabicText), defaultValue: 0) as int;
  }

  static Future<void> saveCount(
      String type, String arabicText, int count) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put(_key(type, arabicText), count);
  }
  static Future<void> clearAll() async {
    final box = Hive.box<dynamic>(_boxName);
    await box.clear();
  }
}
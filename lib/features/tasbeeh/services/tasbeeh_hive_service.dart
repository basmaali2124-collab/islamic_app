import 'package:hive_flutter/hive_flutter.dart';

class TasbeehHiveService {
  static const String _boxName = 'tasbeeh_counts';

  static Future<void> openBox() async {
    await Hive.openBox<dynamic>(_boxName);
  }
  static int getCount(String tasbihName) {
    final box = Hive.box<dynamic>(_boxName);
    return box.get('count_$tasbihName', defaultValue: 0) as int;
  }

  static Future<void> saveCount(String tasbihName, int count) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('count_$tasbihName', count);
  }

  static Future<void> resetCount(String tasbihName) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('count_$tasbihName', 0);
  }

  static Future<void> saveTasbih(String tasbihName, int target) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('target_$tasbihName', target);

    final names = getTasbihNames();
    if (!names.contains(tasbihName)) {
      names.add(tasbihName);
      await box.put('tasbih_names', names);
    }
  }

  static int getTarget(String tasbihName) {
    final box = Hive.box<dynamic>(_boxName);
    return box.get('target_$tasbihName', defaultValue: 33) as int;
  }

  static List<String> getTasbihNames() {
    final box = Hive.box<dynamic>(_boxName);
    final saved = box.get('tasbih_names');
    if (saved == null) return [];
    return List<String>.from(saved as List);
  }

  static Map<String, int> getAllTasbihs() {
    final defaults = {
      'سبحان الله': 33,
      'الحمد لله': 33,
      'الله أكبر': 33,
    };

    final savedNames = getTasbihNames();
    for (final name in savedNames) {
      defaults[name] = getTarget(name);
    }

    return defaults;
  }
}
import 'package:hive_flutter/hive_flutter.dart';
import 'package:islamic_app/features/notifications/models/reminder_model.dart';

class RemindersHiveService {
  static const String _boxName = 'reminders';

  static Future<void> openBox() async {
    await Hive.openBox<dynamic>(_boxName);
  }

  static List<ReminderModel> getAll() {
    final box = Hive.box<dynamic>(_boxName);
    return box.values
        .map((e) => ReminderModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> save(ReminderModel reminder) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put(reminder.id.toString(), reminder.toMap());
  }

  static Future<void> delete(int id) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.delete(id.toString());
  }

  static int generateId() {
    final box = Hive.box<dynamic>(_boxName);
    if (box.isEmpty) return 100; 
    final ids = box.keys.map((e) => int.tryParse(e.toString()) ?? 0).toList();
    return ids.reduce((a, b) => a > b ? a : b) + 1;
  }
}
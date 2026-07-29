import 'package:hive_flutter/hive_flutter.dart';

class QuranHiveService {
  static const String _boxName = 'quran_progress';

  static Future<void> openBox() async {
    await Hive.openBox<dynamic>(_boxName);
  }

  static Future<void> saveLastRead({
    required int surahNumber,
    required String surahName,
    required int ayahNumber,
  }) async {
    final box = Hive.box<dynamic>(_boxName);
    await box.put('last_surah_number', surahNumber);
    await box.put('last_surah_name', surahName);
    await box.put('last_ayah_number', ayahNumber);
  }

  static Map<String, dynamic>? getLastRead() {
    final box = Hive.box<dynamic>(_boxName);
    final surahNumber = box.get('last_surah_number');
    if (surahNumber == null) return null;
    return {
      'surahNumber': surahNumber,
      'surahName': box.get('last_surah_name', defaultValue: ''),
      'ayahNumber': box.get('last_ayah_number', defaultValue: 1),
    };
  }

  static Future<void> toggleFavourite(int surahNumber) async {
    final box = Hive.box<dynamic>(_boxName);
    final favs = _getFavouritesList(box);
    if (favs.contains(surahNumber)) {
      favs.remove(surahNumber);
    } else {
      favs.add(surahNumber);
    }
    await box.put('favourites', favs);
  }

  static bool isFavourite(int surahNumber) {
    final box = Hive.box<dynamic>(_boxName);
    return _getFavouritesList(box).contains(surahNumber);
  }

  static List<int> getFavourites() {
    final box = Hive.box<dynamic>(_boxName);
    return _getFavouritesList(box);
  }

  static List<int> _getFavouritesList(Box box) {
    final raw = box.get('favourites', defaultValue: <int>[]);
    return List<int>.from(raw);
  }
}
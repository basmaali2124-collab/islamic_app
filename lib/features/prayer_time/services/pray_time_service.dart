import 'package:dio/dio.dart';
import 'package:islamic_app/features/prayer_time/models/prayer_model.dart';

class PrayerService {
  final dio = Dio();
  Future<PrayerModel> featchPrayerTime() async {
    try {
      final response = await dio.get(
        'https://api.aladhan.com/v1/timingsByCity',
        queryParameters: {'city': 'Menofia', 'country': 'Egypt', 'method': 5},
      );
      return PrayerModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load prayer times');
    }
  }
}

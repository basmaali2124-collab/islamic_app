import 'package:dio/dio.dart';
import 'package:islamic_app/features/Quran/models/ayah.dart';
import 'package:islamic_app/features/Quran/models/surah_model.dart';

class QuranService {
  final Dio _dio;

  QuranService() : _dio = Dio(BaseOptions(
          baseUrl: 'https://api.alquran.cloud/v1',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ));

  Future<List<Surah>> getAllSurahs() async {
    try {
      final response = await _dio.get('/surah');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => Surah.fromJson(json)).toList();
      } else {
        throw Exception('فشل جلب السور: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('خطأ في الشبكة: ${e.message}');
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع: $e');
    }
  }

  Future<List<Ayah>> getSurahAyahs(int surahNumber, {String edition = 'quran-uthmani'}) async {
    try {
      final response = await _dio.get('/surah/$surahNumber/$edition');
      if (response.statusCode == 200) {
        final List<dynamic> ayahsJson = response.data['data']['ayahs'];
        return ayahsJson.map((json) => Ayah.fromJson(json)).toList();
      } else {
        throw Exception('فشل جلب الآيات: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('خطأ في الشبكة: ${e.message}');
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع: $e');
    }
  }
}
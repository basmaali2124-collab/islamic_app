import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:islamic_app/app.dart';
import 'package:islamic_app/features/Quran/services/quran_hive_service.dart';
import 'package:islamic_app/features/azkar/services/azkar_hive_service.dart';
import 'package:islamic_app/features/notifications/services/notification_service.dart';
import 'package:islamic_app/features/notifications/services/prayer_toggle_hive_service.dart';
import 'package:islamic_app/features/notifications/services/reminders_hive_service.dart';
import 'package:islamic_app/features/tasbeeh/services/tasbeeh_hive_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Hive.initFlutter();
  await NotificationService.init();
  await TasbeehHiveService.openBox();
  await AzkarHiveService.openBox();
  await QuranHiveService.openBox();
  await RemindersHiveService.openBox();
  await PrayerTogglesHiveService.openBox();
  runApp(const MyApp());
}
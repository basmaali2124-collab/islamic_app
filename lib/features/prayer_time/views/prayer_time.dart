import 'package:flutter/material.dart';
import '../models/prayer_model.dart';
import '../services/pray_time_service.dart';
import '../widgets/pray_card.dart';
import '../widgets/date_card.dart';
import '../widgets/prayer_header.dart';

class PrayerTimeView extends StatefulWidget {
  const PrayerTimeView({super.key});

  @override
  State<PrayerTimeView> createState() => _PrayerTimeViewState();
}

class _PrayerTimeViewState extends State<PrayerTimeView> {
  final PrayerService service = PrayerService();
  late Future<PrayerModel> prayerFuture;

  @override
  void initState() {
    super.initState();
    prayerFuture = service.featchPrayerTime();
  }

  String _getNextPrayer(PrayerModel data) {
    final now = TimeOfDay.now();
    final prayers = {
      'Fajr': data.fajr,
      'Sunrise': data.sunrise,
      'Dhuhr': data.dhuhr,
      'Asr': data.asr,
      'Maghrib': data.maghrib,
      'Isha': data.isha,
    };
    for (final entry in prayers.entries) {
      final parts = entry.value.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      if (hour > now.hour || (hour == now.hour && minute > now.minute)) {
        return entry.key;
      }
    }
    return 'Fajr';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      body: FutureBuilder<PrayerModel>(
        future: prayerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF3D3522)),
            );
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading prayer times"));
          }

          final data = snapshot.data!;
          final nextPrayer = _getNextPrayer(data);

          final prayers = [
            (en: 'Fajr',    ar: 'الفجر',   time: data.fajr,    icon: Icons.nightlight_round),
            (en: 'Sunrise', ar: 'الشروق',  time: data.sunrise, icon: Icons.wb_twilight),
            (en: 'Dhuhr',   ar: 'الظهر',   time: data.dhuhr,   icon: Icons.wb_sunny),
            (en: 'Asr',     ar: 'العصر',   time: data.asr,     icon: Icons.sunny_snowing),
            (en: 'Maghrib', ar: 'المغرب',  time: data.maghrib, icon: Icons.wb_twilight_outlined),
            (en: 'Isha',    ar: 'العشاء',  time: data.isha,    icon: Icons.nights_stay),
          ];

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              const SizedBox(height: 50),
              Header(
                boldText: 'Prayer Times',
                normalText: 'Menofia, Egypt',
                isPrayer: true,
              ),
              const SizedBox(height: 16),
              DateCard(
                weekday: data.weekday,
                gregorianDate: "${data.gregorianDay} ${data.gregorianMonth}",
                hijriDate: "${data.hijriMonth} ${data.hijriDay}, ${data.hijriYear}",
              ),
              const SizedBox(height: 20),
              ...prayers.map((p) => PrayCard(
                    prayerNameEn: p.en,
                    prayerNameAr: p.ar,
                    prayerTime: p.time,
                    isNext: p.en == nextPrayer,
                    icon: p.icon,
                  )),
              const SizedBox(height: 30),
            ],
          );
        },
      ),
    );
  }
}
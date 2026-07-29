import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamic_app/features/home/services/prayer_info_helper.dart';
import 'package:islamic_app/features/home/widgets/header_data.dart';
import 'package:islamic_app/features/home/widgets/home_background.dart';
import 'package:islamic_app/features/home/widgets/home_body.dart';
import 'package:islamic_app/features/prayer_time/models/prayer_model.dart';
import 'package:islamic_app/features/prayer_time/services/pray_time_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final PrayerService _service = PrayerService();
  late Future<PrayerModel> _prayerFuture;

  @override
  void initState() {
    super.initState();
    _prayerFuture = _service.featchPrayerTime();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFF3D3522),
        body: FutureBuilder<PrayerModel>(
          future: _prayerFuture,
          builder: (context, snapshot) {
            String hijriDate    = '...';
            String gregorianDate = '...';
            String prayerName   = '...';
            String prayerTime   = '...';
            String remaining    = '...';

            if (snapshot.hasData) {
              final data = snapshot.data!;
              final info = PrayerInfoHelper.getNextPrayerInfo(data);
              hijriDate     = '${data.hijriDay} ${data.hijriMonth}, ${data.hijriYear}';
              gregorianDate = '${data.gregorianDay} ${data.gregorianMonth}';
              prayerName    = info['name']!;
              prayerTime    = info['time']!;
              remaining     = info['remaining']!;
            }

            return SizedBox(
              height: MediaQuery.sizeOf(context).height,
              child: Stack(
                children: [
                  const HomeBackground(),
                  HeaderData(
                    hijriDate: hijriDate,
                    gregorianDate: gregorianDate,
                    prayerName: prayerName,
                    prayerTime: prayerTime,
                    remaining: remaining,
                  ),
                  HomeBody(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:islamic_app/app_color.dart';
import 'package:islamic_app/features/azkar/views/evening_azkar.dart';
import 'package:islamic_app/features/azkar/views/morning_azkar.dart';
import 'package:islamic_app/features/home/widgets/body_card.dart';
import 'package:islamic_app/features/home/widgets/next_prayer.dart';
import 'package:islamic_app/features/prayer_time/views/prayer_time.dart';
import 'package:islamic_app/features/tasbeeh/views/digital_tasbeeh.dart';

class HomeBody extends StatelessWidget {
  HomeBody({super.key});

  final List<CardItem> cards = [
    CardItem(
      url: 'assets/images/salah.png',
      title: 'Prayer Times',
      subtitle: 'Daily Salah schedule',
      accentColor: const Color(0xFF6B5E3E),
      onTap: (context) {Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PrayerTimeView()),
        );},
    ),
    CardItem(
      url: 'assets/images/morinig.png',
      title: 'Morning Azkar',
      subtitle: 'Start your day with blessings',
      accentColor: const Color(0xFFB8892A),
      onTap: (context) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => MorningAzkar()),
        );
      },
    ),
    CardItem(
      url: 'assets/images/evenning.png',
      title: 'Evening Azkar',
      subtitle: 'End your day in peace',
      accentColor: const Color(0xFF8B7355),
      onTap: (context) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EveningAzkar()),
        );
      },
    ),
    CardItem(
      url: 'assets/images/tasabh.png',
      title: 'Digital Tasbeeh',
      subtitle: 'Count your dhikr',
      accentColor: const Color(0xFF9A7A3A),
      onTap: (context) {Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DigitalTasbeeh()),
        );},
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: MediaQuery.sizeOf(context).height * 0.63,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(36),
            topRight: Radius.circular(36),
          ),
          color: Color.fromARGB(255, 255, 255, 255),
        ),
        child: Column(
          children: [
            const NextPrayer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFE8C97A), Color(0xFF6B5E3E)],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Explore',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                itemCount: cards.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return BodyCard(item: cards[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

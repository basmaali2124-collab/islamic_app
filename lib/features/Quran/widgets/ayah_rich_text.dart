import 'package:flutter/material.dart';
import 'package:islamic_app/features/Quran/models/ayah.dart';

class AyahRichText extends StatelessWidget {
  final List<Ayah> ayahs;
  final int surahNumber;

  const AyahRichText({
    super.key,
    required this.ayahs,
    required this.surahNumber,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      text: TextSpan(
        children: [
          ...ayahs.expand(
            (ayah) => [
              TextSpan(
                text: ayah.text,
                style: const TextStyle(
                  fontSize: 26,
                  height: 1.7,
                  color: Color(0xFF0F172A),
                ),
              ),
              TextSpan(
                text: '  ﴿${ayah.numberInSurah}﴾  ',
                style: const TextStyle(
                  fontSize: 22,
                  height: 1.7,
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

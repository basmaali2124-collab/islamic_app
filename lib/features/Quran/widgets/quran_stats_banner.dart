import 'package:flutter/material.dart';

class QuranStatsBanner extends StatelessWidget {
  const QuranStatsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF3D3522), Color(0xFF6B5C38)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _statItem('114', 'Surahs'),
            _divider(),
            _statItem('6,236', 'Ayahs'),
            _divider(),
            _statItem('30', 'Juz'),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
              color: Color(0xFFD4C5A0),
              fontSize: 13,
            )),
      ],
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 36, color: Colors.white24);
  }
}
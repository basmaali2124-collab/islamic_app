import 'package:flutter/material.dart';

class PrayerTogglesCard extends StatelessWidget {
  final Map<String, bool> prayerToggles;
  final Map<String, String> prayerEmojis;
  final void Function(String, bool) onChanged;

  const PrayerTogglesCard({
    super.key,
    required this.prayerToggles,
    required this.prayerEmojis,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text(
              'Prayer Reminders',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEDE8DC)),
            ),
            child: Column(
              children: prayerToggles.keys.map((prayer) {
                final isLast = prayer == prayerToggles.keys.last;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      child: Row(
                        children: [
                          Text(
                            prayerEmojis[prayer]!,
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            prayer,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          const Spacer(),
                          Switch(
                            value: prayerToggles[prayer]!,
                            activeColor: const Color(0xFF3D3522),
                            onChanged: (v) => onChanged(prayer, v),
                          ),
                        ],
                      ),
                    ),
                    if (!isLast)
                      const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: Color(0xFFEDE8DC),
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
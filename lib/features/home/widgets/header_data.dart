import 'package:flutter/material.dart';

class HeaderData extends StatelessWidget {
  final String hijriDate;
  final String gregorianDate;
  final String prayerName;
  final String prayerTime;
  final String remaining;

  const HeaderData({
    super.key,
    required this.hijriDate,
    required this.gregorianDate,
    required this.prayerName,
    required this.prayerTime,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 60,
      left: 20,
      right: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _DateBadge(text: hijriDate),
              const SizedBox(width: 8),
              _DateBadge(text: gregorianDate),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            prayerName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.access_time_rounded,
                  color: Color(0xFFD4C5A0), size: 14),
              const SizedBox(width: 4),
              Text(
                prayerTime,
                style: const TextStyle(
                  color: Color(0xFFD4C5A0),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha:0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8C97A),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  remaining,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  final String text;
  const _DateBadge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFD4C5A0),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
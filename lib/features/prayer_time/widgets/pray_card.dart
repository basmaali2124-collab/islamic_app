import 'package:flutter/material.dart';

class PrayCard extends StatelessWidget {
  const PrayCard({
    super.key,
    required this.prayerNameEn,
    required this.prayerNameAr,
    required this.prayerTime,
    this.isNext = false,
    this.icon = Icons.access_time_rounded,
  });

  final String prayerNameEn;
  final String prayerNameAr;
  final String prayerTime;
  final bool isNext;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isNext ? const Color(0xFF3D3522) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isNext ? Colors.transparent : const Color(0xFFEDE8DC),
          ),
          boxShadow: isNext
              ? [
                  BoxShadow(
                    color: const Color(0xFF3D3522).withValues(alpha:0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isNext
                    ? Colors.white.withValues(alpha:0.15)
                    : const Color(0xFFF0EBE0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isNext ? Colors.white : const Color(0xFF3D3522),
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prayerNameEn,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: isNext ? Colors.white : const Color(0xFF1A1A1A),
                  ),
                ),
                Text(
                  prayerNameAr,
                  style: TextStyle(
                    fontSize: 13,
                    color: isNext ? Colors.white60 : const Color(0xFF9A8C6A),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              prayerTime,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isNext ? Colors.white : const Color(0xFF3D3522),
              ),
            ),
            if (isNext) ...[
              const SizedBox(width: 8),
              const Icon(Icons.notifications_active_rounded,
                  color: Colors.white70, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}
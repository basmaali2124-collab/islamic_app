import 'package:flutter/material.dart';

class NextPrayer extends StatelessWidget {
  const NextPrayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFDF6E3), Color(0xFFEEE0BC)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2CFA0), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFB8892A).withValues(alpha:0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFB8892A).withValues(alpha:0.3),
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFFB8892A),
              size: 20,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TODAY'S INSPIRATION",
                  style: TextStyle(
                    color: const Color(0xFF6B5E3E).withValues(alpha:0.6),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'الابتسامة في وجه أخيك صدقة.',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: Color(0xFF3D3522),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Smiling at your brother is charity.',
                  style: TextStyle(
                    color: Color(0xFF7A6A48),
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),
          const Icon(
            Icons.nightlight_round,
            color: Color(0xFFB8892A),
            size: 26,
          ),
        ],
      ),
    );
  }
}
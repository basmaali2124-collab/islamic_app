import 'package:flutter/material.dart';

class AzkarHeader extends StatelessWidget {
  final bool isMorning;
  final VoidCallback onBack;

  const AzkarHeader({
    super.key,
    required this.isMorning,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFBF6EC),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onBack,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEDE8DC)),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 16,
                      color: Color(0xFF3D3522),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  isMorning ? 'Morning Azkar' : 'Evening Azkar',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const Spacer(),

                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D3522),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isMorning
                        ? Icons.wb_sunny_rounded
                        : Icons.nights_stay_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
    this.isPrayer = false,
    required this.boldText,
    required this.normalText,
  });

  final String boldText;
  final String normalText;
  final bool isPrayer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (isPrayer)
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEDE8DC)),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    size: 16, color: Color(0xFF3D3522)),
              ),
            ),
          if (isPrayer) const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                boldText,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              Row(
                children: [
                  if (isPrayer)
                    const Icon(Icons.location_on_outlined,
                        size: 14, color: Color(0xFF9A8C6A)),
                  Text(
                    normalText,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9A8C6A),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
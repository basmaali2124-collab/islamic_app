import 'package:flutter/material.dart';

class CurrentTasbihWidget extends StatelessWidget {
  final String currentTasbih;

  const CurrentTasbihWidget({super.key, required this.currentTasbih});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 16,right: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF3D3522),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            currentTasbih,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 24,
              color: Colors.white,
            ),
            textDirection: TextDirection.rtl,
          ),
        ),
      ),
    );
  }
}
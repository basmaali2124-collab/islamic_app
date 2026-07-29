import 'package:flutter/material.dart';

class ResetButtonWidget extends StatelessWidget {
  final VoidCallback onTap;

  const ResetButtonWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFFF0EBE0),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEDE8DC)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.restart_alt_rounded,
                  size: 22, color: Color(0xFF3D3522)),
              SizedBox(width: 8),
              Text(
                'Reset',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3D3522),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class ZkrResetButton extends StatelessWidget {
  final VoidCallback onReset;

  const ZkrResetButton({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: onReset,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFF0EBE0),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Reset',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF3D3522),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
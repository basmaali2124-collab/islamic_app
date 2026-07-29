import 'package:flutter/material.dart';

class ZkrCheckButton extends StatelessWidget {
  final bool isCompleted;

  const ZkrCheckButton({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: isCompleted ? Colors.white : const Color(0xFFF2F4F4),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check_rounded,
        size: 18,
        color: isCompleted ? const Color(0xFF3D3522) : Colors.grey.shade400,
      ),
    );
  }
}
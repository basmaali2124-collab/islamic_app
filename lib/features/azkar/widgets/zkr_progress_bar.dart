import 'package:flutter/material.dart';

class ZkrProgressBar extends StatelessWidget {
  final double progress;
  final bool isCompleted;

  const ZkrProgressBar({
    super.key,
    required this.progress,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: 4,
        backgroundColor: isCompleted
            ? Colors.white.withValues(alpha:0.2)
            : const Color(0xFFEDE8DC),
        valueColor: AlwaysStoppedAnimation<Color>(
          isCompleted ? Colors.white : const Color(0xFF3D3522),
        ),
      ),
    );
  }
}
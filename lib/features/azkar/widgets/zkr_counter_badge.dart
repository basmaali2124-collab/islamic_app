import 'package:flutter/material.dart';

class ZkrCounterBadge extends StatelessWidget {
  final int current;
  final int total;
  final bool isCompleted;

  const ZkrCounterBadge({
    super.key,
    required this.current,
    required this.total,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isCompleted
            ? Colors.white.withValues(alpha:0.15)
            : const Color(0xFFF0EBE0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$current / $total',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isCompleted ? Colors.white : const Color(0xFF3D3522),
        ),
      ),
    );
  }
}
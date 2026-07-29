import 'package:flutter/material.dart';

class CounterButtonWidget extends StatelessWidget {
  final int count;
  final int target;
  final VoidCallback onTap;

  const CounterButtonWidget({
    super.key,
    required this.count,
    required this.target,
    required this.onTap,
  });

  bool get isReached => count >= target;
  double get progress => (count / target).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 260,
              height: 260,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: const Color(0xFFEDE8DC),
                valueColor: AlwaysStoppedAnimation<Color>(
                  isReached ? const Color(0xFF3D3522) : const Color(0xFF3D3522),
                ),
              ),
            ),

            Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                color: isReached ? const Color(0xFF3D3522) : Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3D3522).withValues(alpha:0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: isReached ? Colors.white : const Color(0xFF3D3522),
                    ),
                  ),
                  if (!isReached)
                    Text(
                      'Tap to count',
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFF9A8C6A),
                      ),
                    ),
                  if (isReached) ...[
                    const Icon(Icons.check_circle_rounded,
                        color: Colors.white, size: 28),
                    const SizedBox(height: 4),
                    const Text(
                      'Target reached!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
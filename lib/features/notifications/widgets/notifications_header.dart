import 'package:flutter/material.dart';

class NotificationsHeader extends StatelessWidget {
  const NotificationsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFBF6EC),
      padding: const EdgeInsets.fromLTRB(20, 52, 20, 16),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notifications',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          Text(
            'Manage your reminders',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF9A8C6A),
            ),
          ),
        ],
      ),
    );
  }
}
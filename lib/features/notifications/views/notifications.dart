import 'package:flutter/material.dart';
import 'package:islamic_app/features/notifications/views/notifications_controller.dart';
import 'package:islamic_app/features/notifications/widgets/add_reminder_dialog.dart';
import 'package:islamic_app/features/notifications/widgets/notifications_header.dart';
import 'package:islamic_app/features/notifications/widgets/prayer_toggles_card.dart';
import 'package:islamic_app/features/notifications/widgets/reminder_card.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  late final NotificationsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = NotificationsController();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const NotificationsHeader(),

          PrayerTogglesCard(
            prayerToggles: _controller.prayerToggles,
            prayerEmojis: _controller.prayerEmojis,
            onChanged: _controller.onToggleChanged,
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'My Reminders',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => AddReminderDialog.show(
                        context,
                        _controller.addReminder,
                      ),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3D3522),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                if (_controller.reminders.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFEDE8DC)),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.notifications_none_rounded,
                            size: 40, color: Color(0xFFBBAA88)),
                        SizedBox(height: 8),
                        Text(
                          'No reminders yet',
                          style: TextStyle(
                            color: Color(0xFF9A8C6A),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                ..._controller.reminders.map((reminder) => ReminderCard(
                      reminder: reminder,
                      onDelete: () => _controller.deleteReminder(reminder.id),
                    )),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
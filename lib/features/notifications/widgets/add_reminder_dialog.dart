import 'package:flutter/material.dart';

class AddReminderDialog {
  static void show(
    BuildContext context,
    Future<void> Function(String title, TimeOfDay time, bool isDaily) onAdd,
  ) {
    final titleController = TextEditingController();
    TimeOfDay selectedTime = TimeOfDay.now();
    bool isDaily = true;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFFFBF6EC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Add Reminder',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'e.g. سبحان الله وبحمده',
                    hintStyle: const TextStyle(color: Color(0xFF9A8C6A)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFEDE8DC)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFEDE8DC)),
                    ),
                  ),
                ),
            
                const SizedBox(height: 12),
            
                GestureDetector(
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: selectedTime,
                    );
                    if (picked != null) {
                      setDialogState(() => selectedTime = picked);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEDE8DC)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time_rounded,
                            color: Color(0xFF3D3522), size: 20),
                        const SizedBox(width: 10),
                        Text(
                          selectedTime.format(context),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF1A1A1A),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            
                const SizedBox(height: 12),
            
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFEDE8DC)),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'Daily',
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: isDaily,
                        activeColor: const Color(0xFF3D3522),
                        onChanged: (v) => setDialogState(() => isDaily = v),
                      ),
                    ],
                  ),
                ),
               
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.of(context, rootNavigator: true).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFF9A8C6A)),
              ),
            ),
            GestureDetector(
              onTap: () async {
                final text = titleController.text.trim();
                if (text.isEmpty) return;
                await onAdd(text, selectedTime, isDaily);
                Navigator.of(context, rootNavigator: true).pop();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF3D3522),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}
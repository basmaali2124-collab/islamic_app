import 'package:flutter/material.dart';

class TasbihDialog {
  static void show(BuildContext context, Function(String, int) onAdd) {
    final tasbihController = TextEditingController();
    final targetController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFBF6EC),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Add new Tasbih',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _dialogField(tasbihController, 'Enter Tasbih', TextInputType.text),
            const SizedBox(height: 12),
            _dialogField(targetController, 'Enter Target', TextInputType.number),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF9A8C6A))),
          ),
          GestureDetector(
            onTap: () {
              final text = tasbihController.text.trim();
              final t = int.tryParse(targetController.text.trim()) ?? 33;
              if (text.isNotEmpty) onAdd(text, t);
              Navigator.of(context, rootNavigator: true).pop();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF3D3522),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Add',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }

  static Widget _dialogField(
    TextEditingController controller,
    String hint,
    TextInputType type,
  ) {
    return TextField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        hintText: hint,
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
    );
  }
}
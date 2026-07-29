import 'package:flutter/material.dart';
import 'package:islamic_app/features/prayer_time/widgets/prayer_header.dart';
import 'package:islamic_app/features/tasbeeh/services/tasbeeh_hive_service.dart';
import 'package:islamic_app/features/tasbeeh/widgets/counter_button.dart';
import 'package:islamic_app/features/tasbeeh/widgets/current_tasbih.dart';
import 'package:islamic_app/features/tasbeeh/widgets/reset_button.dart';
import 'package:islamic_app/features/tasbeeh/widgets/tasbeh_dialog.dart';
import 'package:islamic_app/features/tasbeeh/widgets/tasbih_list.dart';

class DigitalTasbeeh extends StatefulWidget {
  const DigitalTasbeeh({super.key});

  @override
  State<DigitalTasbeeh> createState() => _DigitalTasbeehState();
}

class _DigitalTasbeehState extends State<DigitalTasbeeh> {
  int count = 0;
  bool isExpanded = false;
  late Map<String, int> tasbihs;
  String currentTasbih = 'سبحان الله';

  int get target => tasbihs[currentTasbih]!;

  @override
  void initState() {
    super.initState();
    tasbihs = TasbeehHiveService.getAllTasbihs();
    count = TasbeehHiveService.getCount(currentTasbih);
  }

  void addTasbih(String newTasbih, int newTarget) {
    setState(() {
      tasbihs[newTasbih] = newTarget;
      currentTasbih = newTasbih;
      count = TasbeehHiveService.getCount(newTasbih);
    });
    TasbeehHiveService.saveTasbih(newTasbih, newTarget);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          Header(boldText: 'Digital Tasbeeh', normalText: 'Count Your dhikr'),
          const SizedBox(height: 24),
          CurrentTasbihWidget(currentTasbih: currentTasbih),
          const SizedBox(height: 32),
          CounterButtonWidget(
            count: count,
            target: target,
            onTap: () {
              setState(() => count++);
              TasbeehHiveService.saveCount(currentTasbih, count);
            },
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Target : $target',
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF9A8C6A),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ResetButtonWidget(
            onTap: () {
              setState(() => count = 0);
              TasbeehHiveService.resetCount(currentTasbih);
            },
          ),
          TasbihListWidget(
            tasbihs: tasbihs,
            currentTasbih: currentTasbih,
            isExpanded: isExpanded,
            onExpansionChanged: (v) => setState(() => isExpanded = v),
            onTap: (t) => setState(() {
              currentTasbih = t;
              count = TasbeehHiveService.getCount(t);
            }),
            showAddDialog: () => TasbihDialog.show(context, addTasbih),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
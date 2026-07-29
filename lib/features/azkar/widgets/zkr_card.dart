import 'package:flutter/material.dart';
import 'package:islamic_app/features/azkar/model/azkar_model.dart';
import 'package:islamic_app/features/azkar/services/azkar_hive_service.dart';
import 'package:islamic_app/features/azkar/widgets/zkr_check_button.dart';
import 'package:islamic_app/features/azkar/widgets/zkr_counter_badge.dart';
import 'package:islamic_app/features/azkar/widgets/zkr_progress_bar.dart';
import 'package:islamic_app/features/azkar/widgets/zkr_reset_button.dart';

class ZkrCard extends StatefulWidget {
  final AzkarModel zkr;
  final String type; 
  final Function(int delta, bool completed, bool reset) onCompleted;

  const ZkrCard({
    super.key,
    required this.zkr,
    required this.type,
    required this.onCompleted,
  });

  @override
  State<ZkrCard> createState() => _ZkrCardState();
}

class _ZkrCardState extends State<ZkrCard> {
  int currentCount = 0;

  bool get isCompleted => currentCount >= widget.zkr.zkrCounter;

  @override
  void initState() {
    super.initState();
    currentCount = AzkarHiveService.getCount(
      widget.type,
      widget.zkr.arabicZkr,
    );
  }

  void incrementCounter() {
    if (currentCount < widget.zkr.zkrCounter) {
      setState(() => currentCount++);
      AzkarHiveService.saveCount(
        widget.type,
        widget.zkr.arabicZkr,
        currentCount,
      );
      widget.onCompleted(1, isCompleted, false);
    }
  }

  void resetCounter() {
    final prev = currentCount;
    final wasCompleted = isCompleted;
    setState(() => currentCount = 0);
    AzkarHiveService.saveCount(widget.type, widget.zkr.arabicZkr, 0);
    widget.onCompleted(-prev, false, wasCompleted);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: incrementCounter,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 2),
        decoration: BoxDecoration(
          color: isCompleted ? const Color(0xFF3D3522) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCompleted ? Colors.transparent : const Color(0xFFEDE8DC),
          ),
          boxShadow: isCompleted
              ? [
                  BoxShadow(
                    color: const Color(0xFF3D3522).withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  ZkrCounterBadge(
                    current: currentCount,
                    total: widget.zkr.zkrCounter,
                    isCompleted: isCompleted,
                  ),
                  const Spacer(),
                  ZkrCheckButton(isCompleted: isCompleted),
                ],
              ),
              const SizedBox(height: 14),
              ZkrProgressBar(
                progress: currentCount / widget.zkr.zkrCounter,
                isCompleted: isCompleted,
              ),
              const SizedBox(height: 14),
              Text(
                widget.zkr.arabicZkr,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  height: 1.8,
                  color: isCompleted ? Colors.white : const Color(0xFF1A1A1A),
                ),
              ),
              Divider(
                color: isCompleted
                    ? Colors.white.withValues(alpha:0.2)
                    : const Color(0xFFEDE8DC),
                height: 24,
              ),
              Text(
                widget.zkr.englishZkr,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color:
                      isCompleted ? Colors.white70 : const Color(0xFF9A8C6A),
                ),
              ),
              if (currentCount > 0 && !isCompleted) ...[
                const SizedBox(height: 8),
                ZkrResetButton(onReset: resetCounter),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
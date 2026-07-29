import 'package:flutter/material.dart';
import 'package:islamic_app/features/azkar/model/azkar_model.dart';
import 'package:islamic_app/features/azkar/services/azkar_hive_service.dart';
import 'package:islamic_app/features/azkar/widgets/azkar_header.dart';
import 'package:islamic_app/features/azkar/widgets/zkr_card.dart';

class AzkarScreen extends StatefulWidget {
  final String title;
  final List<AzkarModel> azkarList;

  const AzkarScreen({
    super.key,
    required this.title,
    required this.azkarList,
  });

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  bool get isMorning => widget.title.toLowerCase().contains('morning');

  @override
  void initState() {
    super.initState();
    AzkarHiveService.checkAndResetIfNewDay();
  }

  void updateCounter(int delta, bool cardJustCompleted, bool cardJustReset) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      body: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: widget.azkarList.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return AzkarHeader(
              isMorning: isMorning,
              onBack: () => Navigator.pop(context),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ZkrCard(
              zkr: widget.azkarList[index - 1],
              type: isMorning ? 'morning' : 'evening',
              onCompleted: updateCounter,
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:islamic_app/features/azkar/model/azkar_model.dart';
import 'package:islamic_app/features/azkar/views/azkar_screen.dart';

class MorningAzkar extends StatelessWidget {
  const MorningAzkar({super.key});

  @override
  Widget build(BuildContext context) {
    return AzkarScreen(title: 'Morning Azkar', azkarList: morningAzkar);
  }
}
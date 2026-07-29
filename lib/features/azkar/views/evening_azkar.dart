import 'package:flutter/material.dart';
import 'package:islamic_app/features/azkar/model/azkar_model.dart';
import 'package:islamic_app/features/azkar/views/azkar_screen.dart';

class EveningAzkar extends StatelessWidget {
  const EveningAzkar({super.key});

  @override
  Widget build(BuildContext context) {
    return AzkarScreen(title: 'Evening Azkar', azkarList: eveningAzkar);
  }
}

import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:flutter/material.dart';

class NewEmergencyViewTexts extends StatelessWidget {
  final String title;
  final String value;

  const NewEmergencyViewTexts({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextDesignSystem.title),
        Text(value, style: TextDesignSystem.body),
      ],
    );
  }
}

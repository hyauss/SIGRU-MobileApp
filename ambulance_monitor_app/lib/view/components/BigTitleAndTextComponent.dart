import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:flutter/material.dart';

class BigTitleAndTextComponent extends StatelessWidget {
  final String title;
  final String value;

  const BigTitleAndTextComponent({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextDesignSystem.title1),
        Text(value, style: TextDesignSystem.body1),
      ],
    );
  }
}

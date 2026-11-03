
import 'package:flutter/material.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/components/TarmReadOnlyField.dart';
import 'package:ambulance_monitor_app/view/components/TarmSpecificQuestionsLabels.dart';

class TarmSpecificQuestionsSection extends StatelessWidget {
  final OccurrenceModel occurrence;

  const TarmSpecificQuestionsSection({
    super.key,
    required this.occurrence,
  });

  String? formatValue(dynamic value) {
    if (value == null) return null;

    if (value is bool) {
      return value ? 'Sim' : 'Não';
    }

    final text = value is List
        ? value.join(', ').trim()
        : value.toString().trim();

    if (text.isEmpty || text == '-') return null;

    switch (text.toLowerCase()) {
      case 'true':
      case 'sim':
        return 'Sim';
      case 'false':
      case 'nao':
      case 'não':
        return 'Não';
      case 'naosei':
        return 'Não sei';
      case 'temsinais':
        return 'Tem sinais';
      default:
        return text;
    }
  }

  @override
  Widget build(BuildContext context) {
    final fields = <Widget>[];

    for (final entry in occurrence.respostasEspecificas.entries) {
      final value = formatValue(entry.value);

      if (value == null) continue;

      fields.add(
        TarmReadOnlyField(
          label: perguntasEspecificasLabels[entry.key] ?? entry.key,
          value: value,
        ),
      );
    }

    if (fields.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        const Text(
          'Perguntas específicas',
          style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        ...fields,
        ],
    ),
    );
  }
}
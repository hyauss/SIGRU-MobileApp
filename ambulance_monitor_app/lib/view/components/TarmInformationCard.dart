
import 'package:flutter/material.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/components/TarmPatientDataSection.dart';
import 'package:ambulance_monitor_app/view/components/TarmSpecificQuestionsSection.dart';

class TarmInformationCard extends StatelessWidget {
  final OccurrenceModel occurrence;

  const TarmInformationCard({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(),
      ),
      title: const Text(
        'Dados do paciente coletados pelo TARM',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 16),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TarmPatientDataSection(occurrence: occurrence),
                TarmSpecificQuestionsSection(occurrence: occurrence),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
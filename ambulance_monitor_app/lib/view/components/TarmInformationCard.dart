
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

  bool _hasValue(dynamic value) {
    if (value == null) return false;

    if (value is String) {
      final text = value.trim().toLowerCase();

      return text.isNotEmpty &&
          text != '-' &&
          text != 'null';
    }

    if (value is List) {
      return value.any(_hasValue);
    }

    if (value is Map) {
      return value.values.any(_hasValue);
    }

    if (value is bool) return true;

    return value.toString().trim().isNotEmpty;
  }

  bool get _hasPatientData {
    return [
      occurrence.falaDoPaciente,
      occurrence.consegueFalar,
      occurrence.mexeOsBracos,
      occurrence.mexeAsPernas,
      occurrence.estaSangrando,
      occurrence.quantoOndeSangrando,
      occurrence.respiracaoPaciente,
      occurrence.estaComFaltaDeAr,
      occurrence.corPeleNormal,
      occurrence.peleQuenteOuFria,
      occurrence.queixasAdicionais,
    ].any(_hasValue);
  }

  bool get _hasSpecificAnswers {
    return occurrence.respostasEspecificas.values.any(_hasValue);
  }

  @override
  Widget build(BuildContext context) {
    // Não exibe o acordeão se todos os dados estiverem vazios.
    if (!_hasPatientData && !_hasSpecificAnswers) {
      return const SizedBox.shrink();
    }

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
                if (_hasPatientData)
                  TarmPatientDataSection(
                    occurrence: occurrence,
                  ),

                if (_hasSpecificAnswers)
                  TarmSpecificQuestionsSection(
                    occurrence: occurrence,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
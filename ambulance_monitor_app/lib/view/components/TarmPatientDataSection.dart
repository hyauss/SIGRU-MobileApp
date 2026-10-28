
import 'package:flutter/material.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/components/TarmReadOnlyField.dart';

class TarmPatientDataSection extends StatelessWidget {
  final OccurrenceModel occurrence;

  const TarmPatientDataSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    final fields = <Widget>[
      TarmReadOnlyField(
        label: 'Como está a fala?',
        value: occurrence.falaDoPaciente,
      ),
      TarmReadOnlyField(
        label: 'Consegue falar?',
        value: occurrence.consegueFalar,
      ),
      TarmReadOnlyField(
        label: 'Mexe os braços?',
        value: occurrence.mexeOsBracos,
      ),
      TarmReadOnlyField(
        label: 'Mexe as pernas?',
        value: occurrence.mexeAsPernas,
      ),
      TarmReadOnlyField(
        label: 'Está sangrando?',
        value: occurrence.estaSangrando,
      ),
      TarmReadOnlyField(
        label: 'Quanto e onde?',
        value: occurrence.quantoOndeSangrando,
      ),
      TarmReadOnlyField(
        label: 'Respiração',
        value: occurrence.respiracaoPaciente,
      ),
      TarmReadOnlyField(
        label: 'Falta de ar?',
        value: occurrence.estaComFaltaDeAr,
      ),
      TarmReadOnlyField(
        label: 'Cor da pele normal?',
        value: occurrence.corPeleNormal,
      ),
      TarmReadOnlyField(
        label: 'Pele quente ou fria?',
        value: occurrence.peleQuenteOuFria,
      ),
      TarmReadOnlyField(
        label: 'Queixas adicionais',
        value: occurrence.queixasAdicionais,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dados do paciente',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        ...fields,
      ],
    );
  }
}
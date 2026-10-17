import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/ReportInabilityView.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewEmergencyView extends StatelessWidget {
  final OccurrenceModel occurrence;
  const NewEmergencyView({super.key, required this.occurrence});

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFFEE0BD),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              "NOVA EMERGÊNCIA RECEBIDA",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (occurrence.occurrenceType == OccurrenceType.ONGOING) ...[
                    Container(
                      height: 35,
                      decoration: BoxDecoration(
                        color: const Color(0xFF98CCDC),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "Emergência em andamento",
                          textAlign: TextAlign.center,
                          style: TextDesignSystem.title,
                        ),
                      ),
                    ),
                  ],

                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Horário da ocorrência",
                    value: "${occurrence.timeOfOccurrence}",
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Endereço",
                    value: occurrence.address,
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Número de vitímas",
                    value: "${occurrence.victims.length}",
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Motivo da emergência",
                    value: occurrence.emergencyMotive,
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Natureza da emergência",
                    value: occurrence.emergencyNature,
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Observações",
                    value: occurrence.observations,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: const Color(0xFFFEE0BD)),
            child: Column(
              children: [
                ButtomOneComponent(
                    text: "Iniciar atendimento",
                    backgroundColor: Color(0xFFF99C30),
                    foregroundColor: Colors.black,
                    onPressed: () async {

                        try {
                            await ambulanceVM.setAvailability(AmbulanceStatus.inRoute);

                            if (!context.mounted) return;

                            Navigator.of(context).pushReplacementNamed('/InRouteView');
                        } catch (e) {
                            debugPrint('[SAMU] Erro ao iniciar atendimento: $e');
                        }
                    },
                  ),

                const SizedBox(height: 10),
                ButtomOneComponent(
                    text: "Informar impossibilidade",
                    backgroundColor: Color(0xFFAA2527),
                    foregroundColor: Colors.white,
                    onPressed: () async {
                    final result = await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return ReportInabilityView();
                        },
                      );
                      if (result == true && context.mounted) {
                        Navigator.of(context).pop(true);
                      }
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

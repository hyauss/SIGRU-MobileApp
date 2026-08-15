import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/components/NewEmergencyView/NewEmergencyViewTexts.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewEmergencyView extends StatelessWidget {
  const NewEmergencyView({super.key});

  @override
  Widget build(BuildContext context) {
    final CRUVM = context.watch<CRUViewModel>();
    final Occurrencemodel occurrence = CRUVM.loadOcorrence();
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
                  NewEmergencyViewTexts(
                    title: "Horário da ocorrência",
                    value: "${occurrence.timeOfOccurrence}",
                  ),
                  SizedBox(height: 16),
                  NewEmergencyViewTexts(
                    title: "Endereço",
                    value: occurrence.address,
                  ),
                  SizedBox(height: 16),
                  NewEmergencyViewTexts(
                    title: "Número de vitímas",
                    value: "${occurrence.numberOfVictims}",
                  ),
                  SizedBox(height: 16),
                  NewEmergencyViewTexts(
                    title: "Motivo da emergência",
                    value: occurrence.emergencyMotive,
                  ),
                  SizedBox(height: 16),
                  NewEmergencyViewTexts(
                    title: "Natureza da emergência",
                    value: occurrence.emergencyNature,
                  ),
                  SizedBox(height: 16),
                  NewEmergencyViewTexts(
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
                SizedBox(
                  width: double.infinity,
                  height: 72,
                  child: GestureDetector(
                    onLongPress: () {
                      print("asdsad");
                    },
                    child: ElevatedButton(
                      onPressed: () {
                        print("asdsa");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF99C30),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Inicar atendimento",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 72,
                  child: GestureDetector(
                    onLongPress: () {},
                    child: ElevatedButton(
                      onPressed: () {
                        print("asdsa");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Informar impossibilidade",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

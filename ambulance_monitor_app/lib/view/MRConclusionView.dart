import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/components/BigTitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MRConclusionView extends StatelessWidget {
  final OccurrenceModel occurrence;
  const MRConclusionView({super.key, required this.occurrence});

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final selectedPacients =
        occurrence.victims.where((pacient) => pacient.needsHospital).toList();
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFBDD4FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              "CONCLUSÃO APÓS TRIAGEM",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
          ),

          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 16),
                BigTitleAndTextComponent(
                  title: "Decisão",
                  value: occurrence.conclusionType?.label ?? "Carregando...",
                ),
                if (occurrence.conclusionType != ConclusionType.inPlace) ...[
                  SizedBox(height: 16),
                  Text("Paciente que será deslocado",style: TextDesignSystem.title,),
                  SizedBox(height: 4),
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: selectedPacients.length,
                    itemBuilder: (context, index) {
                      var patient = selectedPacients[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(patient.name ?? "Nome não informado",style: TextDesignSystem.body),
                      );
                    },
                  ),
                  
                  TitleAndTextComponent(
                    title: "Hospital",
                    value: occurrence.hospital ?? "Carregando...",
                  ),
                  SizedBox(height: 16),
                  TitleAndTextComponent(
                    title: "Endereço",
                    value: occurrence.hospitalLocation ?? "Carregando...",
                  ),
                ],
              ],
            ),
          ),

          if (occurrence.conclusionType != ConclusionType.inPlace) ...[
            Padding(
              padding: EdgeInsets.only(bottom: 35, right: 25, left: 25),
              child: Container(
                height: 35,
                decoration: BoxDecoration(
                  color:
                      occurrence.conclusionType ==
                                  ConclusionType.hospitalOnlyVagaZero ||
                              occurrence.conclusionType ==
                                  ConclusionType.hospitalManyVagaZero
                          ? const Color(0xFFEBC78E)
                          : const Color(0xFF98CCDC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    occurrence.conclusionType ==
                                ConclusionType.hospitalOnlyVagaZero ||
                            occurrence.conclusionType ==
                                ConclusionType.hospitalManyVagaZero
                        ? "Vaga zero"
                        : "Vaga comum",
                    textAlign: TextAlign.center,
                    style: TextDesignSystem.title,
                  ),
                ),
              ),
            ),
          ],

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: const Color(0xFFBDD4FE)),
            child: Column(
              children: [
                ButtomOneComponent(
                  text:
                      occurrence.conclusionType == ConclusionType.inPlace
                          ? "Iniciar tratamento"
                          : "Iniciar deslocamento",
                  backgroundColor: Color(0xFF2D418C),
                  foregroundColor: Colors.white,
                  onPressed: () {
                    if (occurrence.conclusionType == ConclusionType.inPlace) {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed('/TelaIncialLocalTreatmentView');
                      ambulanceVM.setAvailability(
                        AmbulanceStatus.localTreatment,
                      );
                    } else {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed('/TelaIncialInHospitalRouteView');
                      ambulanceVM.setAvailability(
                        AmbulanceStatus.inHospitalRoute,
                      );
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

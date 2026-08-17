import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/NewEmergencyView/NewEmergencyViewTexts.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InRouteView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CRUVM = context.read<CRUViewModel>();
    final occurrence = CRUVM.loadOcorrence();
     final ambulanceVM = context.watch<AmbulanceViewModel>();
    return PopScope(
      canPop: false,
      child: Scaffold(
        drawer: const AppDrawer(),
        backgroundColor: const Color(0xFFE2E1E1),
        appBar: AppBar(
          backgroundColor: const Color(0xFFE2E1E1),
          title: const Text(''),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 10, right: 20),
              child: Image.asset(
                'assets/imagens/samu-seeklogo-without-text.png',
                height: 40,
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Status da ambulância",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Padding(padding: const EdgeInsets.only(bottom: 8)),
                  Text(
                    "Em deslocamento até emergência",
                    style: TextStyle(
                      color: const Color(0xFF356ABE),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
            Padding(padding: const EdgeInsets.only(bottom: 20)),
      
            Expanded(
              child: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.88,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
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
                        SizedBox(height: 50),
                        SizedBox(
                          width: double.infinity,
                          height: 72,
                          child: GestureDetector(
                            onLongPress: () {
                              Navigator.of(context).pushReplacementNamed('/PerformingTriageView');
                              ambulanceVM.setAvailability(AmbulanceStatus.triage);
                            },
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2D418C),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: const Text(
                                "Chegou no local",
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
                ),
              ),
            ),
            Padding(padding: const EdgeInsets.only(bottom: 20)),
          ],
        ),
      ),
    );
  }
}

import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/ButtomTwoComponent.dart';
import 'package:ambulance_monitor_app/view/components/PatientCard.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class PerformingTriageView extends StatefulWidget {
  const PerformingTriageView({super.key});

  @override
  State<PerformingTriageView> createState() => _PerformingTriageViewState();
}

class _PerformingTriageViewState extends State<PerformingTriageView> {
  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final CRUVM = context.watch<CRUViewModel>();
    final occurrence = CRUVM.loadOcorrence();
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
                    "Realizando triagem",
                    style: TextStyle(
                      color: const Color(0xFF9E35BE),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Padding(padding: const EdgeInsets.only(bottom: 20)),

            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.91,
                height: MediaQuery.of(context).size.height * 0.77,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      SizedBox(height: 16),

                      ButtomTwoComponent(
                        text: "Relatar risco",
                        backgroundColor: Color(0xFFAA2527),
                        foregroundColor: Colors.white,
                        onPressed: () {
                          print("asdsad");
                        },
                      ),

                      SizedBox(height: 16),

                      ButtomTwoComponent(
                        text: "Abandono de cena",
                        backgroundColor: Color(0xFFAA2527),
                        foregroundColor: Colors.white,
                        onPressed: () {
                          print("asdsad");
                        },
                      ),

                      SizedBox(height: 16),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: occurrence.victims.length,
                                itemBuilder: (context, index) {
                                  var patient = occurrence.victims[index];
                                  return Patientcard(
                                    key: ValueKey(patient.id),
                                    index: index,
                                    patient: patient,
                                  );
                                },
                              ),

                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 8,
                                  bottom: 12,
                                ),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: GestureDetector(
                                    onLongPress: () {
                                      CRUVM.addPatient(PatientModel(id: Uuid().v4()));
                                    },
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        "Cadastrar paciente  +",
                                        style: TextStyle(
                                          color: Color(0xFF29439A),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                      ButtomOneComponent(
                        text: "Triagem realizada",
                        backgroundColor: Color(0xFF2D418C),
                        foregroundColor: Colors.white,
                        onPressed: () {
                          // Navigator.of(context).pushReplacementNamed('/PerformingTriageView');
                          ambulanceVM.setAvailability(AmbulanceStatus.awaitingMedicalReguladtor);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

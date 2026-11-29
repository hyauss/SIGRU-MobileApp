import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaIncialLocalTreatmentView extends StatefulWidget {
  const TelaIncialLocalTreatmentView({super.key});

  @override
  State<TelaIncialLocalTreatmentView> createState() => _TelaIncialLocalTreatmentViewState();
}

class _TelaIncialLocalTreatmentViewState extends State<TelaIncialLocalTreatmentView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
    });
  }

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFFE2E1E1),
        appBar: AppBar(
          backgroundColor: const Color(0xFFE2E1E1),
          title: const Text(''),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 10, right: 20),
              child: Text(
                'SIGRU',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
        drawer: const AppDrawer(),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AmbulanceStatusComponent(),
            Padding(padding: const EdgeInsets.only(bottom: 20)),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.88,
                height: MediaQuery.of(context).size.height * 0.79,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/imagens/medical-kit.png',
                        width: 221,
                        height: 148,
                      ),
                      SizedBox(
                        width: 221,
                        child: Text(
                          'Realizando o tratamento dos pacientes no local',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.all(30),
                        child: Column(
                          children:[
                            ButtomThreeComponent(text: "Editar dados do paciente", backgroundColor: const Color(0xFF255F58), foregroundColor: Colors.white, onPressed: () {
                            Navigator.of(context).pushNamed('/EditPacientInfoView');
                          },),
                          SizedBox(height: 24),
                          ButtomThreeComponent(text: "Tratamento finalizado", backgroundColor: const Color(0xFF2D418C), foregroundColor: Colors.white, onPressed: () async {
                            try {
                              await ambulanceVM.setAvailability(
                                AmbulanceStatus.awaitingRadioOperator,
                              );

                              if (!context.mounted) return;

                              Navigator.of(context).pushReplacementNamed(
                                '/AwaitingRadioOperatorView',
                              );
                            } catch (e) {
                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Erro ao finalizar tratamento: $e'),
                                ),
                              );
                            }
                          },),
                          ]
                        ),
                      )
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

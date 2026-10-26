import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CaseHandoverView extends StatefulWidget {
  const CaseHandoverView({super.key});

  @override
  State<CaseHandoverView> createState() => _CaseHandoverViewState();
}

class _CaseHandoverViewState extends State<CaseHandoverView> {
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
                        'assets/imagens/arrow-left-right-filled.png',
                        width: 221,
                        height: 148,
                      ),
                      SizedBox(height: 10,),
                      SizedBox(
                        width: 221,
                        child: Text(
                          'Aguardando finalização da passagem do caso',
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
                          ButtomThreeComponent(text: "Passagem finalizada", backgroundColor: const Color(0xFF2D418C), foregroundColor: Colors.white, onPressed: () async {
                            try {
                              await ambulanceVM.finalizarPassagemCaso();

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
                                  content: Text('Erro ao finalizar passagem do caso: $e'),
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

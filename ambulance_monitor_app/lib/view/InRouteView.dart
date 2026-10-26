import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InRouteView extends StatefulWidget {
  const InRouteView({super.key});

  @override
  State<InRouteView> createState() => _InRouteViewState();
}

class _InRouteViewState extends State<InRouteView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cruVM = context.read<CRUViewModel>();
      if (cruVM.occurrence == null) {
        cruVM.fetchOccurrence();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final CRUVM = context.watch<CRUViewModel>();
    final occurrence = CRUVM.occurrence;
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
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AmbulanceStatusComponent(),
            Padding(padding: const EdgeInsets.only(bottom: 20)),
            Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.91,
                  height: MediaQuery.of(context).size.height * 0.79,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (occurrence != null)
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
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
                              ],
                            ),
                          ),
                        )
                        else
                          const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        SizedBox(height: 50),

                        ButtomOneComponent(
                          text: "Chegou no local",
                          backgroundColor: Color(0xFF2D418C),
                          foregroundColor: Colors.white,
                          onPressed: () {
                            ambulanceVM.setAvailability(AmbulanceStatus.triage);
                            Navigator.of(
                              context,
                            ).pushReplacementNamed('/PerformingTriageView');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            // Padding(padding: const EdgeInsets.only(bottom: 20)),
          ],
        ),
      ),
    );
  }
}

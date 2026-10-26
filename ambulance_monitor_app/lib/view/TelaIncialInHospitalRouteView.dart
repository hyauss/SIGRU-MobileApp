import 'package:ambulance_monitor_app/core/designSystem/Text/TextDesignSystem.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/DoesHospitalHaveBedView.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaIncialInHospitalRouteView extends StatefulWidget {
  const TelaIncialInHospitalRouteView({super.key});

  @override
  State<TelaIncialInHospitalRouteView> createState() =>
      _TelaIncialInHospitalRouteViewState();
}

class _TelaIncialInHospitalRouteViewState
    extends State<TelaIncialInHospitalRouteView> {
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
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final occurrence = CRUVM.occurrence;
    if (occurrence == null) {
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
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }
    final selectedPacients = occurrence.victims.where((pacient) => pacient.needsHospital).toList();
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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 24),
                      TitleAndTextComponent(
                        title: "Hospital",
                        value: occurrence.hospital ?? "Não informado...",
                      ),
                      SizedBox(height: 24),
                      TitleAndTextComponent(
                        title: "Endereço",
                        value:
                            occurrence.hospitalLocation ?? "Não informado...",
                      ),
                      SizedBox(height: 24),
                      Text(
                        "Paciente que será deslocado",
                        style: TextDesignSystem.title,
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: selectedPacients.length,
                        itemBuilder: (context, index) {
                          var patient = selectedPacients[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              patient.name ?? "Nome não informado",
                              style: TextDesignSystem.body,
                            ),
                          );
                        },
                      ),

                      Padding(
                        padding: EdgeInsets.only(bottom: 35),
                        child: Container(
                          height: 35,
                          decoration: BoxDecoration(
                            color:
                                occurrence.conclusionType ==
                                        ConclusionType.hospitalVagaZero
                                    ? const Color(0xFFEBC78E)
                                    : const Color(0xFF98CCDC),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              occurrence.conclusionType ==
                                      ConclusionType.hospitalVagaZero
                                  ? "Vaga zero"
                                  : "Vaga comum",
                              textAlign: TextAlign.center,
                              style: TextDesignSystem.title,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.only(bottom: 24),
                        child: ButtomThreeComponent(
                          text: "Editar dados do paciente",
                          backgroundColor: const Color(0xFF255F58),
                          foregroundColor: Colors.white,
                          onPressed: () {
                            Navigator.of(
                              context,
                            ).pushNamed('/EditPacientInfoView');
                          },
                        ),
                      ),
                      ButtomThreeComponent(
                        text: "Chegou no Hospital",
                        backgroundColor: const Color(0xFF2D418C),
                        foregroundColor: Colors.white,
                        onPressed: () {
                          if (occurrence.conclusionType ==
                              ConclusionType.hospitalVagaZero) {
                            ambulanceVM.setAvailability(
                              AmbulanceStatus.caseHandover,
                            );
                            Navigator.of(
                              context,
                            ).pushNamed('/CaseHandoverView');
                          } else {
                            showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return DoesHospitalHaveBedView();
                            },
                          );
                          }
                        },
                      ),
                      SizedBox(height: 24),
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

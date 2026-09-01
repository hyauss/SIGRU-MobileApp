import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/MRConclusionView.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaIncialMRView extends StatefulWidget {
  const TelaIncialMRView({super.key});

  @override
  State<TelaIncialMRView> createState() => _TelaIncialMRViewState();
}

class _TelaIncialMRViewState extends State<TelaIncialMRView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final CRUVM = context.read<CRUViewModel>();
      final ambulanceVM = context.read<AmbulanceViewModel>();
      final disponivel = ambulanceVM.getAvailability();
      final occurrence = CRUVM.loadOcorrence();
      if (occurrence.conclusionType != null && disponivel == AmbulanceStatus.awaitingMedicalReguladtor) {
        switch (occurrence.conclusionType) {
          case ConclusionType.hospitalManyVagaZero:
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MRConclusionView(occurrence: occurrence);
              },
            );
          case ConclusionType.hospitalOnlyVagaZero:
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MRConclusionView(occurrence: occurrence);
              },
            );
          case ConclusionType.hospitalManyVagaNormal:
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MRConclusionView(occurrence: occurrence);
              },
            );
          case ConclusionType.hospitalOnlyVagaNormal:
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MRConclusionView(occurrence: occurrence);
              },
            );
          case ConclusionType.inPlace:
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MRConclusionView(occurrence: occurrence);
              },
            );
          default:
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final disponivel = ambulanceVM.getAvailability();
    return Scaffold(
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
      drawer: const AppDrawer(),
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
                  switch (disponivel) {
                    AmbulanceStatus.available => "Disponível",
                    AmbulanceStatus.notAvailable => "Indisponível",
                    AmbulanceStatus.inRoute => "Em deslocamento até emergência",
                    AmbulanceStatus.triage => "Realizando triagem",
                    AmbulanceStatus.awaitingMedicalReguladtor =>
                      "Aguardando instruções do Médico Regulador",
                  },
                  style: TextStyle(
                    color: switch (disponivel) {
                      AmbulanceStatus.available => const Color(0xFF3C6C1E),
                      AmbulanceStatus.notAvailable => Colors.red,
                      AmbulanceStatus.inRoute => const Color(0xFF356ABE),
                      AmbulanceStatus.triage => const Color(0xFF9E35BE),
                      AmbulanceStatus.awaitingMedicalReguladtor => const Color(
                        0xFFBE8E35,
                      ),
                    },
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          Padding(padding: const EdgeInsets.only(bottom: 20)),

          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.88,
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 60),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/imagens/broadcast.png',
                      width: 221,
                      height: 148,
                    ),

                    SizedBox(
                      width: 180,
                      child: Text(
                        'Aguardando instruções do médico regulador',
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
                      child: ButtomThreeComponent(text: "Editar dados do(s) paciente(s)", backgroundColor: const Color(0xFF255F58), foregroundColor: Colors.white, onPressed: () {

                      },),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

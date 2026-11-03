import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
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
  bool _modalOpened = false;

  @override
  void initState() {
    super.initState();
    final cruVM = context.read<CRUViewModel>();
    cruVM.addListener(_checkConclusion);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (cruVM.occurrence == null) {
        await cruVM.fetchOccurrence();
      }
      await _checkConclusion();
    });
  }

  Future<void> _checkConclusion() async {
    if (!mounted || _modalOpened) return;

    final cruVM = context.read<CRUViewModel>();
    final ambulanceVM = context.read<AmbulanceViewModel>();
    final occurrence = cruVM.occurrence;

    if (occurrence != null && occurrence.conclusionType != null) {
      final disponivel = await ambulanceVM.getAvailability();
      if (!mounted) return;

      if (disponivel == AmbulanceStatus.awaitingMedicalReguladtor && !_modalOpened) {
        _modalOpened = true;
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return MRConclusionView(occurrence: occurrence);
          },
        ).then((_) {
          _modalOpened = false;
        });
      }
    }
  }

  @override
  void dispose() {
    context.read<CRUViewModel>().removeListener(_checkConclusion);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                      SizedBox(height: 10,),
                      SizedBox(
                        width: 221,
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

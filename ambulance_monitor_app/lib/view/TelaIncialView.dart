import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/NewEmergencyView.dart';
import 'package:ambulance_monitor_app/view/components/SyncStatusBadge.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Telaincialview extends StatefulWidget {
  const Telaincialview({super.key});

  @override
  State<Telaincialview> createState() => _TelaincialviewState();
}

class _TelaincialviewState extends State<Telaincialview> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  late CRUViewModel _cruVM;

  String? _lastHandledOccurrenceId;

  @override
  void initState() {
    super.initState();

    _cruVM = context.read<CRUViewModel>();
    _cruVM.addListener(_onOccurrenceChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      await _onOccurrenceChanged();

      if (!mounted) return;

      await _checkAmbulanceStatus();
    });
  }

  Future<void> _onOccurrenceChanged() async {
    if (!mounted) return;

    final cruVM = context.read<CRUViewModel>();
    final ambulanceVM = context.read<AmbulanceViewModel>();

    final occurrence = cruVM.occurrence;
    if (occurrence == null || occurrence.isCancelled) return;

    final disponivel = await ambulanceVM.getAvailability();
    if (!mounted) return;

    if (disponivel != AmbulanceStatus.available) return;

    // Evita abrir a mesma ocorrência várias vezes
    if (_lastHandledOccurrenceId == occurrence.id) return;

    _lastHandledOccurrenceId = occurrence.id;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      try {
        await _audioPlayer.play(
          AssetSource('sounds/beep.mp3'),
        );
      } catch (e) {
        debugPrint('Erro ao reproduzir som da emergência: $e');
      }

      if (!mounted) return;

      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return NewEmergencyView(
            occurrence: occurrence,
          );
        },
      );
    });
  }

  Future<void> _checkAmbulanceStatus() async {
    if (!mounted) return;

    final ambulanceVM = context.read<AmbulanceViewModel>();
    final disponivel = await ambulanceVM.getAvailability();
    if (!mounted) return;

    switch (disponivel) {
      case AmbulanceStatus.inRoute:
        Navigator.of(context).pushReplacementNamed('/InRouteView');

      case AmbulanceStatus.awaitinHospitalBed:
        Navigator.of(context)
            .pushReplacementNamed('/AwaitingHospitalBedView');

      case AmbulanceStatus.awaitingMedicalReguladtor:
        Navigator.of(context)
            .pushReplacementNamed('/TelaIncialMRView');

      case AmbulanceStatus.caseHandover:
        Navigator.of(context)
            .pushReplacementNamed('/CaseHandoverView');

      case AmbulanceStatus.awaitingRadioOperator:
        Navigator.of(context)
            .pushReplacementNamed('/AwaitingRadioOperatorView');

      case AmbulanceStatus.inHospitalRoute:
        Navigator.of(context)
            .pushReplacementNamed('/TelaIncialInHospitalRouteView');

      case AmbulanceStatus.localTreatment:
        Navigator.of(context)
            .pushReplacementNamed('/TelaIncialLocalTreatmentView');

      case AmbulanceStatus.replenishingMaterials:
        Navigator.of(context)
            .pushReplacementNamed('/ReplenishingMaterialsView');

      case AmbulanceStatus.triage:
        Navigator.of(context)
            .pushReplacementNamed('/PerformingTriageView');

      default:
        break;
    }
  }

  @override
  void dispose() {
    _cruVM.removeListener(_onOccurrenceChanged);
    _audioPlayer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E1E1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E1E1),
        title: const Text(''),
        actions: [
          const Padding(
            padding: EdgeInsets.only(top: 10, right: 12),
            child: SyncStatusBadge(),
          ),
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
              height: MediaQuery.of(context).size.height * 0.77,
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
                        'Aguardando nova emergência',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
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

import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:flutter/material.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:provider/provider.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';

class AwaitingRadioOperatorView extends StatefulWidget {
  const AwaitingRadioOperatorView({super.key});

  @override
  State<AwaitingRadioOperatorView> createState() =>
      _AwaitingRadioOperatorViewState();
}

class _AwaitingRadioOperatorViewState extends State<AwaitingRadioOperatorView> with WidgetsBindingObserver {

  late final CRUViewModel cruVM;
  bool _navigating = false;

  @override
  void initState() {
    super.initState();

    cruVM = context.read<CRUViewModel>();
    cruVM.addListener(_onAmbulanceReleased);
    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
        _onAmbulanceReleased();
        await _checkReleaseStatus();
    });
  }

  @override
    void didChangeAppLifecycleState(AppLifecycleState state) {
        if (state == AppLifecycleState.resumed) {
            _checkReleaseStatus();
        }
    }

  Future<void> _checkReleaseStatus() async {
    try {
        final ambulanceVM = context.read<AmbulanceViewModel>();
        final status = await ambulanceVM.getAvailability();

        if (!mounted) return;

        if (status == AmbulanceStatus.replenishingMaterials) {
            _navigateToReplenishment();
        }
    } catch (e) {
        debugPrint(
        '[AwaitingRadioOperatorView] Erro ao verificar liberação: $e',
        );
    }
    }

  void _onAmbulanceReleased() {
    if (!mounted || _navigating || !cruVM.ambulanceReleasedByRO) {
        return;
    }

    _navigateToReplenishment();
    }

    void _navigateToReplenishment() {
    if (!mounted || _navigating) return;

    _navigating = true;
    cruVM.clearAmbulanceReleasedByRO();

    Navigator.of(context).pushReplacementNamed(
        '/ReplenishingMaterialsView',
    );
    }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    cruVM.removeListener(_onAmbulanceReleased);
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
            const AmbulanceStatusComponent(),
            const Padding(
              padding: EdgeInsets.only(bottom: 20),
            ),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.88,
                height: MediaQuery.of(context).size.height * 0.75,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Padding(
                  padding: EdgeInsets.only(top: 60),
                  child: Column(
                    children: [
                      Image(
                        image: AssetImage(
                          'assets/imagens/broadcast.png',
                        ),
                        width: 221,
                        height: 148,
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 221,
                        child: Text(
                          'Aguardando liberação do rádio operador',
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
      ),
    );
  }
}

import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:ambulance_monitor_app/service/LoginService.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:ambulance_monitor_app/view/AwaitingHospitalBedView.dart';
import 'package:ambulance_monitor_app/view/AwaitingRadioOperatorView.dart';
import 'package:ambulance_monitor_app/view/BluetoothView.dart';
import 'package:ambulance_monitor_app/view/CadastroVitimaView.dart';
import 'package:ambulance_monitor_app/view/CaseHandoverView.dart';
import 'package:ambulance_monitor_app/view/DadosAmbulanciaView.dart';
import 'package:ambulance_monitor_app/view/DadosCRUView.dart';
import 'package:ambulance_monitor_app/view/InRouteView.dart';
import 'package:ambulance_monitor_app/view/LoginView.dart';
import 'package:ambulance_monitor_app/view/PerformingTriageView.dart';
import 'package:ambulance_monitor_app/view/ReplenishingMaterialsView.dart';
import 'package:ambulance_monitor_app/view/TelaIncialInHospitalRouteView.dart';
import 'package:ambulance_monitor_app/view/TelaIncialLocalTreatmentView.dart';
import 'package:ambulance_monitor_app/view/TelaIncialMRView.dart';
import 'package:ambulance_monitor_app/view/TelaIncialView.dart';
import 'package:ambulance_monitor_app/view/editPacientInfoView.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/AuthViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
  // Inicializa o SyncManager logo após o primeiro frame para abertura instantânea da tela
  WidgetsBinding.instance.addPostFrameCallback((_) {
    SyncManagerService.instance.initialize();
  });
}

class MyApp extends StatelessWidget {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  const MyApp({super.key});

  static void _handleOccurrenceCancelled(OccurrenceModel cancelledOccurrence) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navContext = navigatorKey.currentContext;
      if (navContext == null) return;

      // Retorna para a tela inicial /home fechando qualquer tela ou modal aberto
      navigatorKey.currentState?.pushNamedAndRemoveUntil('/home', (route) => false);

      // Exibe diálogo informando sobre o cancelamento
      showDialog(
        context: navContext,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.cancel, color: Color(0xFFAA2527), size: 28),
              SizedBox(width: 8),
              Text("Ocorrência Cancelada"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Esta ocorrência foi cancelada pela central.",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              if (cancelledOccurrence.cancelamento?.motivo.isNotEmpty == true) ...[
                Text(
                  "Motivo: ${cancelledOccurrence.cancelamento!.motivo}",
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 6),
              ],
              if (cancelledOccurrence.cancelamento?.descricao.isNotEmpty == true) ...[
                Text("Descrição: ${cancelledOccurrence.cancelamento!.descricao}"),
                const SizedBox(height: 6),
              ],
              const SizedBox(height: 10),
              const Text(
                "A ambulância retornou para o status Disponível.",
                style: TextStyle(
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text(
                "OK",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final ambulanceService = AmbulanceService();
    final cruService = CRUService();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(LoginService(), TokenService()),
        ),
        ChangeNotifierProvider(
          create: (_) => AmbulanceViewModel(ambulanceService),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final cruVM = CRUViewModel(cruService, ambulanceService: ambulanceService);
            cruVM.onOccurrenceCancelled = (cancelledOccurrence) {
              _handleOccurrenceCancelled(cancelledOccurrence);
            };
            return cruVM;
          },
        ),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Ambulance Monitor',
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: Colors.black,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => LoginView(),
          '/home': (context) => Telaincialview(),
          '/DadosAmbulanciaView': (context) => DadosAmbulanciaView(),
          '/bluetooth': (context) => BluetoothView(),
          '/vitima': (context) => CadastroVitimaView(),
          '/InRouteView': (context) => InRouteView(),
          '/PerformingTriageView': (context) => PerformingTriageView(),
          '/TelaIncialMRView': (context) => TelaIncialMRView(),
          '/EditPacientInfoView': (context) => EditPacientInfoView(),
          '/TelaIncialLocalTreatmentView':
              (context) => TelaIncialLocalTreatmentView(),
          '/TelaIncialInHospitalRouteView':
              (context) => TelaIncialInHospitalRouteView(),
          '/CaseHandoverView': (context) => CaseHandoverView(),
          '/ReplenishingMaterialsView':
              (context) => ReplenishingMaterialsView(),
          '/AwaitingHospitalBedView': (context) => AwaitingHospitalBedView(),
          '/AwaitingRadioOperatorView': (context) => const AwaitingRadioOperatorView(),
          '/DadosCRUView': (context) => const DadosCRUView(),
        },
      ),
    );
  }
}

import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:ambulance_monitor_app/service/LoginService.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:ambulance_monitor_app/view/AwaitingHospitalBedView.dart';
import 'package:ambulance_monitor_app/view/BluetoothView.dart';
import 'package:ambulance_monitor_app/view/CadastroVitimaView.dart';
import 'package:ambulance_monitor_app/view/CaseHandoverView.dart';
import 'package:ambulance_monitor_app/view/DadosAmbulanciaView.dart';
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
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(LoginService(), TokenService()),
        ),
        ChangeNotifierProvider(
          create: (_) => AmbulanceViewModel(AmbulanceService()),
        ),
        ChangeNotifierProvider(create: (_) => CRUViewModel(CRUService())),
      ],
      child: MaterialApp(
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
        initialRoute: '/home',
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
        },
      ),
    );
  }
}

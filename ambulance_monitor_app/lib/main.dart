import 'package:ambulance_monitor_app/service/LoginService.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:ambulance_monitor_app/view/bluetooth_view.dart';
import 'package:ambulance_monitor_app/view/home_view.dart';
import 'package:ambulance_monitor_app/view/login_view.dart';
import 'package:ambulance_monitor_app/view/vitima_view.dart';
import 'package:ambulance_monitor_app/viewModel/AuthViewModel.dart';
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
      ],
      child: MaterialApp(
        title: 'Ambulance Monitor',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => LoginView(),
          '/home': (context) => HomeView(),
          '/bluetooth': (context) => BluetoothView(),
          '/vitima': (context) => CadastroVitimaView(),
        },
      ),
    );
  }
}

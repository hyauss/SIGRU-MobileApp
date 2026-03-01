import 'package:ambulance_monitor_app/view/bluetooth_page.dart';
import 'package:ambulance_monitor_app/view/home_page.dart';
import 'package:ambulance_monitor_app/view/login_page.dart';
import 'package:ambulance_monitor_app/view/vitima_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { 
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ambulance Monitor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(), 
        '/home': (context) => HomePage(),
        '/bluetooth': (context) => BluetoothPage(),
        '/vitima': (context) => CadastroVitimaPage(),
      },
    );
  }
}

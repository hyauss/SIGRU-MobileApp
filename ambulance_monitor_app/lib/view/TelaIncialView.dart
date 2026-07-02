import 'package:flutter/material.dart';

class Telaincialview extends StatefulWidget {
  const Telaincialview({super.key});

  @override
  State<Telaincialview> createState() => _TelaincialviewState();
}

class _TelaincialviewState extends State<Telaincialview> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text('Tela Inicial'),
      ),
      drawer: Drawer(
        //padding
        child: SafeArea(
          child: Column(
            
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.of(
                    context,
                  ).pushNamed('/home');
                },
              ),
              ListTile(
                leading: Icon(Icons.bluetooth),
                title: Text('Bluetooth'),
                onTap: () {
                  Navigator.of(context).pushNamed('/bluetooth');
                },
              ),
              ListTile(
                leading: Icon(Icons.medical_information_outlined),
                title: Text('Vítima'),
                onTap: () {
                  Navigator.of(context).pushNamed('/vitima');
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('Logout'),
                onTap: () {
                  Navigator.of(context).pushReplacementNamed('/');
                },
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}

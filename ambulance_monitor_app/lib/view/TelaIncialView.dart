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
      drawer: Drawer(
        //padding
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.of(context).pushNamed('/home');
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding( padding:  EdgeInsets.symmetric(horizontal: 16),
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Status da ambulância",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Padding(padding: const EdgeInsets.only(bottom: 8)),

                const Text("viewModelAmbulance"),
              ],
            ),
          ),

          Padding(padding: const EdgeInsets.only(bottom: 20)),

          Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/imagens/broadcast.png',
                  height: 148,
                  width: 221,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/NewEmergencyView.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Telaincialview extends StatefulWidget {
  const Telaincialview({super.key});

  @override
  State<Telaincialview> createState() => _TelaincialviewState();
}

class _TelaincialviewState extends State<Telaincialview> {
  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final disponivel = ambulanceVM.isAvalible();
    final CRUVM = context.watch<CRUViewModel>();
 WidgetsBinding.instance.addPostFrameCallback((_) {
    if (CRUVM.loadOcorrence() != null) {
      Occurrencemodel occurrence = CRUVM.loadOcorrence();
      switch (occurrence.occurrenceType) {
        case "NEW":
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context){
            return NewEmergencyView();
          }
        );
      }
    }
 });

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
      drawer: Drawer(
        //padding
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.of(context).pushReplacementNamed('/home');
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
                  disponivel ? "Disponível" : "Indisponível",
                  style: TextStyle(
                    color: disponivel ? const Color(0xFF3C6C1E) : Colors.red,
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

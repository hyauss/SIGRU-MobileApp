import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/AuthViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final CRUVM = context.watch<CRUViewModel>();
    final authVM = context.watch<AuthViewModel>();
    return Drawer(
      //padding
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.menu),
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.of(context).pushReplacementNamed('/home');
              },
            ),
            if (ambulanceVM.getAvailability() != AmbulanceStatus.available &&
                ambulanceVM.getAvailability() != AmbulanceStatus.inRoute &&
                ambulanceVM.getAvailability() !=
                    AmbulanceStatus.notAvailable &&
                ambulanceVM.getAvailability() !=
                    AmbulanceStatus.caseHandover &&
                ambulanceVM.getAvailability() !=
                    AmbulanceStatus.replenishingMaterials) ...[
              ListTile(
                leading: Icon(Icons.medical_information_outlined),
                title: Text('Dados do paciente'),
                onTap: () {
                  Navigator.of(context).pushReplacementNamed('/EditPacientInfoView');
                },
              ),
            ],

            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Dados da ambulância'),
              onTap: () {
                Navigator.of(context).pushNamed('/DadosAmbulanciaView');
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
              leading: Icon(Icons.logout),
              title: Text('Desconectar'),
              onTap: () async {
                CRUVM.disconnect();
                await authVM.logout();
                if (context.mounted) {
                  Navigator.of(context).pushReplacementNamed('/');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

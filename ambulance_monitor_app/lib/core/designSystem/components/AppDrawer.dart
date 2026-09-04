import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    return Drawer(
      //padding
      child: SafeArea(
        child: Column(
          children: [
            // ListTile(
            //   leading: Icon(Icons.home),
            //   title: Text('Home'),
            //   onTap: () {
            //     Navigator.of(context).pushReplacementNamed('/home');
            //   },
            // ),
            ListTile(
              leading: Icon(Icons.bluetooth),
              title: Text('Bluetooth'),
              onTap: () {
                Navigator.of(context).pushNamed('/bluetooth');
              },
            ),
            if (ambulanceVM.getAvailability() != AmbulanceStatus.available &&
                ambulanceVM.getAvailability() != AmbulanceStatus.inRoute &&
                ambulanceVM.getAvailability() !=
                    AmbulanceStatus.notAvailable) ...[
              ListTile(
                leading: Icon(Icons.medical_information_outlined),
                title: Text('Vítima'),
                onTap: () {
                  Navigator.of(context).pushNamed('/EditPacientInfoView');
                },
              ),
            ],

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
    );
  }
}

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
    final cruVM = context.watch<CRUViewModel>();
    final authVM = context.watch<AuthViewModel>();
    return Drawer(
      //padding
      child: SafeArea(
        child: FutureBuilder<AmbulanceStatus>(
          future: ambulanceVM.getAvailability(),
          builder: (context, snapshot) {
            final disponivel = snapshot.data;
            final canShowPatientData = disponivel != null &&
                disponivel != AmbulanceStatus.available &&
                disponivel != AmbulanceStatus.inRoute &&
                disponivel != AmbulanceStatus.notAvailable &&
                disponivel != AmbulanceStatus.caseHandover &&
                disponivel != AmbulanceStatus.awaitingRadioOperator &&
                disponivel != AmbulanceStatus.replenishingMaterials;
            final canShowCRUData = disponivel != null &&
              [
                AmbulanceStatus.inRoute,
                AmbulanceStatus.triage,
                AmbulanceStatus.awaitingMedicalReguladtor,
                AmbulanceStatus.localTreatment,
                AmbulanceStatus.inHospitalRoute,
                AmbulanceStatus.awaitinHospitalBed,
                AmbulanceStatus.caseHandover,
                AmbulanceStatus.awaitingRadioOperator,
              ].contains(disponivel) &&
              !cruVM.ambulanceReleasedByRO;

            return Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.menu),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('Home'),
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed('/home');
                  },
                ),
                if (canShowPatientData) ...[
                  ListTile(
                    leading: const Icon(Icons.medical_information_outlined),
                    title: const Text('Dados do paciente'),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/EditPacientInfoView');
                    },
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Dados da ambulância'),
                  onTap: () {
                    Navigator.of(context).pushNamed('/DadosAmbulanciaView');
                  },
                ),
                if (canShowCRUData) ...[
                  ListTile(
                    leading: const Icon(Icons.sync_alt),
                    title: const Text('Dados coletados pelo CRU'),
                    onTap: () {
                      Navigator.of(context).pushNamed('/DadosCRUView');
                    },
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.bluetooth),
                  title: const Text('Bluetooth'),
                  onTap: () {
                    Navigator.of(context).pushNamed('/bluetooth');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Desconectar'),
                  onTap: () async {
                    try {
                      final statusAtual = await ambulanceVM.getAvailability();

                      if (statusAtual == AmbulanceStatus.available) {
                        await ambulanceVM.setAvailability(
                          AmbulanceStatus.notAvailable,
                        );
                      }

                      cruVM.disconnect();
                      await authVM.logout();

                      if (context.mounted) {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          '/',
                          (route) => false,
                        );
                      }
                    } catch (e) {
                      debugPrint('[AppDrawer] Erro ao desconectar: $e');

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Não foi possível desconectar. Tente novamente.',
                            ),
                          ),
                        );
                      }
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

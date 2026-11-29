import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/AbandoningSceneView.dart';
import 'package:ambulance_monitor_app/view/ReportRiscView.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/view/components/ButtomTwoComponent.dart';
import 'package:ambulance_monitor_app/view/components/PatientCard.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class PerformingTriageView extends StatefulWidget {
  const PerformingTriageView({super.key});

  @override
  State<PerformingTriageView> createState() => _PerformingTriageViewState();
}

class _PerformingTriageViewState extends State<PerformingTriageView> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      final cruVM = context.read<CRUViewModel>();

      if (cruVM.occurrence == null) {
          await cruVM.fetchOccurrence();
      }

      if (!mounted) return;

      final quantidadeVitimas =
          cruVM.occurrence?.quantidadeVitimas ?? 0;

      cruVM.inicializarPacientesPorQuantidade(quantidadeVitimas);
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final cruVM = context.watch<CRUViewModel>();
    final occurrence = cruVM.occurrence;
    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        drawer: const AppDrawer(),
        backgroundColor: const Color(0xFFE2E1E1),
        appBar: AppBar(
          backgroundColor: const Color(0xFFE2E1E1),
          title: const Text(''),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 10, right: 20),
              child: Text(
                'SIGRU',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AmbulanceStatusComponent(),
            Padding(padding: const EdgeInsets.only(bottom: 20)),

            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: 25),
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.91,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          SizedBox(height: 16),
                
                          ButtomTwoComponent(
                            text: "Relatar risco",
                            backgroundColor: Color(0xFFAA2527),
                            foregroundColor: Colors.white,
                            onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return ReportIRiscView();
                            },
                          );
                            },
                          ),
                
                          SizedBox(height: 16),
                
                          ButtomTwoComponent(
                            text: "Abandono de cena",
                            backgroundColor: Color(0xFFAA2527),
                            foregroundColor: Colors.white,
                            onPressed: () {
                              showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return AbandoningSceneView();
                            },
                          );
                            },
                          ),
                
                          SizedBox(height: 32),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (occurrence != null)
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: occurrence.victims.length,
                                    itemBuilder: (context, index) {
                                      var patient = occurrence.victims[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 24),
                                        child: Patientcard(
                                          key: ValueKey(patient.id),
                                          index: index,
                                          patient: patient,
                                        ),
                                      );
                                    },
                                  ),
                
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 12,
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: GestureDetector(
                                        onLongPress: () {
                                          cruVM.addPatient(
                                            PatientModel(id: Uuid().v4()),
                                          );
                                        },
                                        child: TextButton(
                                          onPressed: () {},
                                          child: const Text(
                                            "Cadastrar paciente  +",
                                            style: TextStyle(
                                              color: Color(0xFF29439A),
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ElevatedButton.icon(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all(
                                Color.fromARGB(255, 107, 110, 122),
                              ),
                              minimumSize: WidgetStateProperty.all(
                                Size(double.infinity, 30),
                              ),
                            ),
                            onPressed: () {
                              if (scrollController.hasClients) {
                                scrollController.animateTo(
                                  0,
                                  duration: const Duration(milliseconds: 500),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            icon: const Icon(
                              Icons.arrow_upward,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Voltar ao topo",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          SizedBox(height: 15),
                          ButtomThreeComponent(
                            text: "Triagem realizada",
                            backgroundColor: Color(0xFF2D418C),
                            foregroundColor: Colors.white,
                            onPressed: () async {
                              final occurrence = cruVM.occurrence;

                              if (occurrence == null || occurrence.victims.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'É necessário cadastrar pelo menos um paciente antes de finalizar a triagem.',
                                    ),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 4),
                                  ),
                                );
                                return;
                              }

                              try {
                                await cruVM.completeTriage();
                              } catch (e) {
                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Erro ao finalizar triagem: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              try {
                                await ambulanceVM.setAvailability(
                                  AmbulanceStatus.awaitingMedicalReguladtor,
                                );
                              } catch (e) {
                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Triagem salva, mas não foi possível atualizar o status da ambulância: $e',
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              if (!context.mounted) return;

                              Navigator.of(context).pushReplacementNamed(
                                '/TelaIncialMRView',
                              );
                            },
                          ),
                          SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

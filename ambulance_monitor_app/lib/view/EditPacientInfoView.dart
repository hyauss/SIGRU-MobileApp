import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/view/components/PatientCard.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class EditPacientInfoView extends StatefulWidget {
  const EditPacientInfoView({super.key});

  @override
  State<EditPacientInfoView> createState() => _EditPacientInfoViewState();
}

class _EditPacientInfoViewState extends State<EditPacientInfoView> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cruVM = context.read<CRUViewModel>();
      if (cruVM.occurrence == null) {
        cruVM.fetchOccurrence();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CRUVM = context.watch<CRUViewModel>();
    final occurrence = CRUVM.occurrence;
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Dados do paciente",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Padding(padding: const EdgeInsets.only(bottom: 20)),
            if (occurrence != null)
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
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
                          SizedBox(height: 10),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: occurrence.victims.length,
                                    itemBuilder: (context, index) {
                                      var patient = occurrence.victims[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 24,
                                        ),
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
                                      top: 8,
                                      bottom: 12,
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: GestureDetector(
                                        onLongPress: () {
                                          CRUVM.addPatient(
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
                            text: "Edição realizada",
                            backgroundColor: Color(0xFF255F58),
                            foregroundColor: Colors.white,
                            onPressed: () {
                              CRUVM.notifyPatientChanged();
                              Navigator.of(context).pushReplacementNamed("/home");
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

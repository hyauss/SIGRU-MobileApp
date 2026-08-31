import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DeletePacientConfirmationView extends StatefulWidget {
  final PatientModel patient;

  const DeletePacientConfirmationView({super.key, required this.patient});

  @override
  State<DeletePacientConfirmationView> createState() => _DeletePacientConfirmationViewState();
}

class _DeletePacientConfirmationViewState extends State<DeletePacientConfirmationView> {
  final TextEditingController motive = TextEditingController();
  @override
  void dispose() {
    motive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cruVM = context.read<CRUViewModel>();
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.4,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFA8A9),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: const Text(
                "Tem certeza que deseja excluir o paciente?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(color: const Color(0xFFFFA8A9)),
                child: Column(
                  children: [
                    ButtomOneComponent(
                      text: "Sim",
                      backgroundColor: Color(0xFFAA2527),
                      foregroundColor: Colors.white,
                      onPressed: () {
                        cruVM.removePatient(widget.patient);
                        Navigator.of(context).pop(false);
                      },
                    ),
              
                    const SizedBox(height: 10),
              
                    SizedBox(
                      width: double.infinity,
                      height: 62,
                      child: GestureDetector(
                        onLongPress: () {
                          Navigator.of(context).pop(false);
                        },
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            side: const BorderSide(color: Colors.red, width: 4),
                          ),
                          child: const Text(
                            "Voltar",
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReportIRiscView extends StatefulWidget {
  const ReportIRiscView({super.key});

  @override
  State<ReportIRiscView> createState() => _ReportIRiscViewState();
}

class _ReportIRiscViewState extends State<ReportIRiscView> {
  final TextEditingController motive = TextEditingController();
  bool _isSending = false;
  @override
  void dispose() {
    motive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cruVM = context.watch<CRUViewModel>();
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.6,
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
                "QUAL O OCORRIDO?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 16),
                    TextField(
                      controller: motive,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: "Explique o ocorrido aqui...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: const Color(0xFFFFA8A9)),
              child: Column(
                children: [
                  ButtomOneComponent(
                    text: "Enviar relato",
                    backgroundColor: Color(0xFFAA2527),
                    foregroundColor: Colors.white,
                    onPressed: () async {
                      if (_isSending) return;

                      final relato = motive.text.trim();

                      if (relato.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Informe o risco identificado.'),
                          ),
                        );
                        return;
                      }

                      setState(() => _isSending = true);

                      try {
                        await cruVM.reportInability(relato);

                        if (!context.mounted) return;

                        cruVM.clearOccurrence();

                        Navigator.of(context).pushNamedAndRemoveUntil(
                          '/home',
                          (route) => false,
                        );
                      } catch (e) {
                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Erro ao enviar relato: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } finally {
                        if (mounted) {
                          setState(() => _isSending = false);
                        }
                      }
                    },
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 62,
                    child: GestureDetector(
                      onLongPress: () {
                        if (_isSending) return;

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
          ],
        ),
      ),
    );
  }
}

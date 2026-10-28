import 'package:ambulance_monitor_app/core/designSystem/components/AmbulanceStatusComponent.dart';
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ambulance_monitor_app/view/components/TarmInformationCard.dart';

class InRouteView extends StatefulWidget {
  const InRouteView({super.key});

  @override
  State<InRouteView> createState() => _InRouteViewState();
}

class _InRouteViewState extends State<InRouteView> {
  final ScrollController _scrollController = ScrollController();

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
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CRUVM = context.watch<CRUViewModel>();
    final occurrence = CRUVM.occurrence;
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    return PopScope(
      canPop: false,
      child: Scaffold(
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
            Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.91,
                  height: MediaQuery.of(context).size.height * 0.79,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (occurrence != null)
                          Expanded(
                            child: ScrollbarTheme(
                              data: ScrollbarThemeData(
                                thumbColor: WidgetStateProperty.all(
                                  const Color(0xFF00BCD4),
                                ),
                              ),
                              child: Scrollbar(
                                controller: _scrollController,
                                thumbVisibility: true,
                                thickness: 6,
                                radius: const Radius.circular(12),
                                child: SingleChildScrollView(
                                  controller: _scrollController,
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      if (occurrence.tem3S) ...[
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEDCA91),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                '3S detectado',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              const SizedBox(height: 8),

                                              if (occurrence.forteValenciaSocial)
                                                const Text('• Forte Valência Social'),

                                              if (occurrence.etiologiaPotencialmenteGrave)
                                                const Text('• Etiologia potencialmente grave'),

                                              if (occurrence.semiologiaPotencialmenteGrave)
                                                const Text('• Semiologia potencialmente grave'),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                      ],

                                      if (occurrence.observations.trim().isNotEmpty) ...[
                                        TitleAndTextComponent(
                                          title: "Descrição da ocorrência",
                                          value: occurrence.observations,
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      TitleAndTextComponent(
                                        title: "Horário da ocorrência",
                                        value: (() {
                                          final data = DateTime.tryParse(
                                            occurrence.timeOfOccurrence.toString(),
                                          );

                                          if (data == null) return 'Não informado';

                                          final dia = data.day.toString().padLeft(2, '0');
                                          final mes = data.month.toString().padLeft(2, '0');
                                          final ano = data.year;
                                          final hora = data.hour.toString().padLeft(2, '0');
                                          final minuto = data.minute.toString().padLeft(2, '0');

                                          return '$dia/$mes/$ano às $hora:$minuto';
                                        })(),
                                      ),

                                      SizedBox(height: 16),

                                      TitleAndTextComponent(
                                        title: "Apelido",
                                        value: occurrence.emergencyMotive,
                                      ),

                                      SizedBox(height: 16),

                                      TitleAndTextComponent(
                                        title: "Município",
                                        value: occurrence.municipio,
                                      ),

                                      const SizedBox(height: 16),

                                      if (occurrence.bairro.trim().isNotEmpty) ...[
                                        TitleAndTextComponent(
                                          title: "Bairro",
                                          value: occurrence.bairro,
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      TitleAndTextComponent(
                                        title: "Logradouro",
                                        value: occurrence.logradouro,
                                      ),

                                      const SizedBox(height: 16),

                                      if (occurrence.numero.trim().isNotEmpty) ...[
                                        TitleAndTextComponent(
                                          title: "Número",
                                          value: occurrence.numero,
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      TitleAndTextComponent(
                                        title: "Ponto de referência",
                                        value: occurrence.referenciaLocal,
                                      ),

                                      const SizedBox(height: 16),

                                      if (occurrence.avenidaProxima.trim().isNotEmpty) ...[
                                        TitleAndTextComponent(
                                          title: "Avenida próxima conhecida",
                                          value: occurrence.avenidaProxima,
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      if (occurrence.referenciaAvenida.trim().isNotEmpty) ...[
                                        TitleAndTextComponent(
                                          title: "Ponto de referência na avenida para acessar o local",
                                          value: occurrence.referenciaAvenida,
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      if (occurrence.quantidadeVitimas != null) ...[
                                        TitleAndTextComponent(
                                          title: "Número de vítimas",
                                          value: "${occurrence.quantidadeVitimas}",
                                        ),
                                        const SizedBox(height: 16),
                                      ],

                                      TitleAndTextComponent(
                                        title: "Gravidade",
                                        value: occurrence.classificacaoRisco,
                                      ),

                                      TitleAndTextComponent(
                                        title: "Gravidade",
                                        value: occurrence.classificacaoRisco,
                                      ),

                                      const SizedBox(height: 24),

                                      TarmInformationCard(
                                        occurrence: occurrence,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),

                        SizedBox(height: 50),

                        ButtomOneComponent(
                          text: "Chegou no local",
                          backgroundColor: Color(0xFF2D418C),
                          foregroundColor: Colors.white,
                          onPressed: () {
                            ambulanceVM.setAvailability(AmbulanceStatus.triage);
                            Navigator.of(
                              context,
                            ).pushReplacementNamed('/PerformingTriageView');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            // Padding(padding: const EdgeInsets.only(bottom: 20)),
          ],
        ),
      ),
    );
  }
}

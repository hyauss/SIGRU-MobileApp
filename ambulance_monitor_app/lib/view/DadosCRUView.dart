
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/view/components/TarmInformationCard.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DadosCRUView extends StatefulWidget {
  const DadosCRUView({super.key});

  @override
  State<DadosCRUView> createState() => _DadosCRUViewState();
}

class _DadosCRUViewState extends State<DadosCRUView> {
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
    final cruVM = context.watch<CRUViewModel>();
    final occurrence = cruVM.occurrence;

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

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dados coletados pelo CRU',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: occurrence == null
                            ? const Center(
                                child: Text(
                                  'Nenhuma ocorrência disponível.',
                                ),
                              )
                            : ScrollbarTheme(
                                data: ScrollbarThemeData(
                                  thumbColor: WidgetStateProperty.all(
                                    const Color(0xFF00BCD4),
                                  ),
                                  trackColor: WidgetStateProperty.all(
                                    const Color(0xFFE2E1E1),
                                  ),
                                  trackBorderColor:
                                      WidgetStateProperty.all(
                                    Colors.transparent,
                                  ),
                                ),
                                child: Scrollbar(
                                  controller: scrollController,
                                  thumbVisibility: true,
                                  trackVisibility: true,
                                  thickness: 6,
                                  radius: const Radius.circular(12),
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    padding: const EdgeInsets.only(
                                      right: 16,
                                      bottom: 8,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        // Alerta 3S
                                        if (occurrence.tem3S) ...[
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFEDCA91),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const Text(
                                                  '3S detectado',
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                if (occurrence
                                                    .forteValenciaSocial)
                                                  const Text(
                                                    '• Forte Valência Social',
                                                  ),
                                                if (occurrence
                                                    .etiologiaPotencialmenteGrave)
                                                  const Text(
                                                    '• Etiologia potencialmente grave',
                                                  ),
                                                if (occurrence
                                                    .semiologiaPotencialmenteGrave)
                                                  const Text(
                                                    '• Semiologia potencialmente grave',
                                                  ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                        ],

                                        if (occurrence.observations
                                            .trim()
                                            .isNotEmpty) ...[
                                          TitleAndTextComponent(
                                            title: 'Descrição da ocorrência',
                                            value: occurrence.observations,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        TitleAndTextComponent(
                                          title: 'Horário da ocorrência',
                                          value: (() {
                                            final data = DateTime.tryParse(
                                              occurrence.timeOfOccurrence
                                                  .toString(),
                                            );

                                            if (data == null) {
                                              return 'Não informado';
                                            }

                                            final dia = data.day
                                                .toString()
                                                .padLeft(2, '0');
                                            final mes = data.month
                                                .toString()
                                                .padLeft(2, '0');
                                            final ano = data.year;
                                            final hora = data.hour
                                                .toString()
                                                .padLeft(2, '0');
                                            final minuto = data.minute
                                                .toString()
                                                .padLeft(2, '0');

                                            return '$dia/$mes/$ano às $hora:$minuto';
                                          })(),
                                        ),
                                        const SizedBox(height: 16),

                                        TitleAndTextComponent(
                                          title: 'Apelido',
                                          value: occurrence.emergencyMotive,
                                        ),
                                        const SizedBox(height: 16),

                                        TitleAndTextComponent(
                                          title: 'Município',
                                          value: occurrence.municipio,
                                        ),
                                        const SizedBox(height: 16),

                                        if (occurrence.bairro
                                            .trim()
                                            .isNotEmpty) ...[
                                          TitleAndTextComponent(
                                            title: 'Bairro',
                                            value: occurrence.bairro,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        TitleAndTextComponent(
                                          title: 'Logradouro',
                                          value: occurrence.logradouro,
                                        ),
                                        const SizedBox(height: 16),

                                        if (occurrence.numero
                                            .trim()
                                            .isNotEmpty) ...[
                                          TitleAndTextComponent(
                                            title: 'Número',
                                            value: occurrence.numero,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        TitleAndTextComponent(
                                          title: 'Ponto de referência',
                                          value: occurrence.referenciaLocal,
                                        ),
                                        const SizedBox(height: 16),

                                        if (occurrence.avenidaProxima
                                            .trim()
                                            .isNotEmpty) ...[
                                          TitleAndTextComponent(
                                            title: 'Avenida próxima conhecida',
                                            value: occurrence.avenidaProxima,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        if (occurrence.referenciaAvenida
                                            .trim()
                                            .isNotEmpty) ...[
                                          TitleAndTextComponent(
                                            title:
                                                'Ponto de referência na avenida para acessar o local',
                                            value: occurrence.referenciaAvenida,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        if (occurrence.quantidadeVitimas !=
                                            null) ...[
                                          TitleAndTextComponent(
                                            title: 'Número de vítimas',
                                            value:
                                                '${occurrence.quantidadeVitimas}',
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        TitleAndTextComponent(
                                          title: 'Gravidade',
                                          value: occurrence.classificacaoRisco,
                                        ),
                                        const SizedBox(height: 24),

                                        // Mesmo acordeão da InRouteView
                                        TarmInformationCard(
                                          occurrence: occurrence,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            const Color.fromARGB(255, 107, 110, 122),
                          ),
                          minimumSize: WidgetStateProperty.all(
                            const Size(double.infinity, 30),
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
                          'Voltar ao topo',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
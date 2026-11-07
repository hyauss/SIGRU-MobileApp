
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/view/ReportInabilityView.dart';
import 'package:ambulance_monitor_app/view/components/ButtomOneComponent.dart';
import 'package:ambulance_monitor_app/view/components/TitleAndTextComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewEmergencyView extends StatefulWidget {
  final OccurrenceModel occurrence;

  const NewEmergencyView({
    super.key,
    required this.occurrence,
  });

  @override
  State<NewEmergencyView> createState() => _NewEmergencyViewState();
}

class _NewEmergencyViewState extends State<NewEmergencyView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final occurrence = widget.occurrence;

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFFFEE0BD),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              'NOVA EMERGÊNCIA RECEBIDA',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),

          // INFORMAÇÕES DA OCORRÊNCIA
          Expanded(
            child: ScrollbarTheme(
              data: ScrollbarThemeData(
                thumbColor: WidgetStateProperty.all(
                  const Color(0xFF00BCD4),
                ),
                trackColor: WidgetStateProperty.all(
                  const Color(0xFFE2E1E1),
                ),
                trackBorderColor: WidgetStateProperty.all(
                  Colors.transparent,
                ),
              ),
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                trackVisibility: true,
                thickness: 6,
                radius: const Radius.circular(12),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 28,
                    top: 16,
                    bottom: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ALERTA 3S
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
                                const Text(
                                  '• Forte Valência Social',
                                ),

                              if (occurrence.etiologiaPotencialmenteGrave)
                                const Text(
                                  '• Etiologia potencialmente grave',
                                ),

                              if (occurrence.semiologiaPotencialmenteGrave)
                                const Text(
                                  '• Semiologia potencialmente grave',
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],

                      // DESCRIÇÃO DA OCORRÊNCIA
                      if (occurrence.observations.trim().isNotEmpty) ...[
                        TitleAndTextComponent(
                          title: 'Descrição da ocorrência',
                          value: occurrence.observations,
                        ),

                        const SizedBox(height: 16),
                      ],

                      // HORÁRIO DA OCORRÊNCIA
                      TitleAndTextComponent(
                        title: 'Horário da ocorrência',
                        value: (() {
                          final data = DateTime.tryParse(
                            occurrence.timeOfOccurrence.toString(),
                          );

                          if (data == null) {
                            return 'Não informado';
                          }

                          final dia =
                              data.day.toString().padLeft(2, '0');
                          final mes =
                              data.month.toString().padLeft(2, '0');
                          final ano = data.year;
                          final hora =
                              data.hour.toString().padLeft(2, '0');
                          final minuto =
                              data.minute.toString().padLeft(2, '0');

                          return '$dia/$mes/$ano às $hora:$minuto';
                        })(),
                      ),

                      const SizedBox(height: 16),

                      // APELIDO
                      TitleAndTextComponent(
                        title: 'Apelido',
                        value: occurrence.emergencyMotive,
                      ),

                      const SizedBox(height: 16),

                      // MUNICÍPIO
                      TitleAndTextComponent(
                        title: 'Município',
                        value: occurrence.municipio,
                      ),

                      const SizedBox(height: 16),

                      // BAIRRO
                      if (occurrence.bairro.trim().isNotEmpty) ...[
                        TitleAndTextComponent(
                          title: 'Bairro',
                          value: occurrence.bairro,
                        ),

                        const SizedBox(height: 16),
                      ],

                      // LOGRADOURO
                      TitleAndTextComponent(
                        title: 'Logradouro',
                        value: occurrence.logradouro,
                      ),

                      const SizedBox(height: 16),

                      // NÚMERO
                      if (occurrence.numero.trim().isNotEmpty) ...[
                        TitleAndTextComponent(
                          title: 'Número',
                          value: occurrence.numero,
                        ),

                        const SizedBox(height: 16),
                      ],

                      // PONTO DE REFERÊNCIA
                      TitleAndTextComponent(
                        title: 'Ponto de referência',
                        value: occurrence.referenciaLocal,
                      ),

                      const SizedBox(height: 16),

                      // AVENIDA PRÓXIMA CONHECIDA
                      if (occurrence.avenidaProxima.trim().isNotEmpty) ...[
                        TitleAndTextComponent(
                          title: 'Avenida próxima conhecida',
                          value: occurrence.avenidaProxima,
                        ),

                        const SizedBox(height: 16),
                      ],

                      // REFERÊNCIA NA AVENIDA
                      if (occurrence.referenciaAvenida.trim().isNotEmpty) ...[
                        TitleAndTextComponent(
                          title:
                              'Ponto de referência na avenida para acessar o local',
                          value: occurrence.referenciaAvenida,
                        ),

                        const SizedBox(height: 16),
                      ],

                      // NÚMERO DE VÍTIMAS
                      if (occurrence.quantidadeVitimas != null) ...[
                        TitleAndTextComponent(
                          title: 'Número de vítimas',
                          value: '${occurrence.quantidadeVitimas}',
                        ),

                        const SizedBox(height: 16),
                      ],

                      // GRAVIDADE
                      TitleAndTextComponent(
                        title: 'Gravidade',
                        value: occurrence.classificacaoRisco,
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              color: Color(0xFFFEE0BD),
            ),
            child: Column(
              children: [
                ButtomOneComponent(
                  text: 'Iniciar atendimento',
                  backgroundColor: const Color(0xFFF99C30),
                  foregroundColor: Colors.black,
                  onPressed: () async {
                    try {
                      await ambulanceVM.setAvailability(
                        AmbulanceStatus.inRoute,
                      );

                      if (!context.mounted) return;

                      Navigator.of(context).pushReplacementNamed(
                        '/InRouteView',
                      );
                    } catch (e) {
                      debugPrint(
                        '[SAMU] Erro ao iniciar atendimento: $e',
                      );
                    }
                  },
                ),

                const SizedBox(height: 10),

                ButtomOneComponent(
                  text: 'Informar impossibilidade',
                  backgroundColor: const Color(0xFFAA2527),
                  foregroundColor: Colors.white,
                  onPressed: () async {
                    final result = await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return ReportInabilityView();
                      },
                    );

                    if (result == true && context.mounted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
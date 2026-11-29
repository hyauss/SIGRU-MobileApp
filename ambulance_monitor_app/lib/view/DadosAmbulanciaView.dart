import 'dart:async';

import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
import 'package:ambulance_monitor_app/service/ColetaEenviaDadosService.dart';
import 'package:ambulance_monitor_app/view/components/SyncStatusBadge.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart' as app_settings;

String rg = "";
String placa = "";

class DadosAmbulanciaView extends StatefulWidget {
  const DadosAmbulanciaView({super.key});

  @override
  State<DadosAmbulanciaView> createState() => _DadosAmbulanciaViewState();
}

class _DadosAmbulanciaViewState extends State<DadosAmbulanciaView> {
  double? latitude;
  double? longitude;
  String? endereco;
  Timer? timer;
  bool temTimer = false;
  bool _isWarningDialogShowing = false;
  int? rpm;
  int? velocidade;
  double? nivelDeCombustivel;
  double? fluxoDeArEntrada;
  int? temperaturaLiqArrefecimento;
  int? temperaturaOleo;
  int? pressaoColetorAdmissao;
  double? tensaoBateria;
  int? pressaoCombustivel;
  double? posicaoAcelerador;
  String? numeroIdentificacao;
  String? indicadorTestes;
  double? nivelEmissao;
  String? falhas;
  String? airbag;
  String? controleEstabilidade;
  int? situacaoEmergencia;
  int? prioridade;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E1E1),
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E1E1),
        title: const Text(''),
        actions: [
          const Padding(
            padding: EdgeInsets.only(top: 10, right: 12),
            child: SyncStatusBadge(),
          ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dados da ambulância',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSection(
                    'Localização',
                    [
                      _buildDataCard(
                        'Latitude',
                        latitude?.toStringAsFixed(6) ?? '...',
                      ),
                      _buildDataCard(
                        'Longitude',
                        longitude?.toStringAsFixed(6) ?? '...',
                      ),
                    ],
                    fullWidthCard: _buildDataCard(
                      'Endereço',
                      endereco ?? 'Carregando...',
                    ),
                  ),

                  _buildSection(
                    'Identificação do Veículo',
                    [
                      _buildDataCard(
                        'VIN',
                        numeroIdentificacao ?? '...',
                      ),
                      _buildDataCard(
                        'Placa',
                        placa.isNotEmpty ? placa : '...',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Desempenho do Motor',
                    [
                      _buildDataCard(
                        'RPM',
                        rpm?.toString() ?? '...',
                      ),
                      _buildDataCard(
                        'Velocidade',
                        '${velocidade ?? 0} km/h',
                      ),
                      _buildDataCard(
                        'Fluxo ar de entrada',
                        '${fluxoDeArEntrada?.toStringAsFixed(1) ?? '...'} g/s',
                      ),
                      _buildDataCard(
                        'Acelerador',
                        '${posicaoAcelerador?.toStringAsFixed(1) ?? '...'}%',
                      ),
                      _buildDataCard(
                        'Pressão coletor',
                        '${pressaoColetorAdmissao ?? 0} kPa',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Combustível e Alimentação',
                    [
                      _buildDataCard(
                        'Combustível',
                        '${nivelDeCombustivel?.toStringAsFixed(1) ?? '...'}%',
                      ),
                      _buildDataCard(
                        'Pressão Comb.',
                        '${pressaoCombustivel ?? 0} kPa',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Condições e Temperaturas',
                    [
                      _buildDataCard(
                        'Temp. Arref.',
                        '${temperaturaLiqArrefecimento ?? 0} ºC',
                      ),
                      _buildDataCard(
                        'Temp. Óleo',
                        '${temperaturaOleo ?? 0} ºC',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Sistema Elétrico',
                    [
                      _buildDataCard(
                        'Bateria',
                        '${tensaoBateria?.toStringAsFixed(1) ?? '...'} V',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Segurança do Veículo',
                    [
                      _buildDataCard(
                        'Airbag',
                        airbag ?? 'Inativo',
                      ),
                      _buildDataCard(
                        'Estabilidade',
                        controleEstabilidade ?? 'Desligado',
                      ),
                    ],
                  ),

                  _buildSection(
                    'Diagnóstico e Monitoramento',
                    [
                      _buildDataCard(
                        'Falhas',
                        falhas ?? '...',
                      ),
                      _buildDataCard(
                        'Testes',
                        indicadorTestes ?? '...',
                      ),
                      _buildDataCard(
                        'Emissão',
                        '${nivelEmissao?.toStringAsFixed(1) ?? '...'}%',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    String title,
    List<Widget> cards, {
    Widget? fullWidthCard,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8E8E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),

          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 8.0;
              final cardWidth =
                  (constraints.maxWidth - spacing) / 2;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final card in cards)
                    SizedBox(
                      width: cardWidth,
                      child: card,
                    ),
                ],
              );
            },
          ),

          if (fullWidthCard != null) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: fullWidthCard,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDataCard(String label, String value) {
    return Container(
      constraints: const BoxConstraints(minHeight: 65),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF777777),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
            softWrap: true,
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    permissao(); // Chamar o método ao inicializar a tela
  }

  @override
  void dispose() {
    timer?.cancel(); // Cancela o Timer ao sair da tela
    super.dispose();
  }

  permissao() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(
                "Permissão Necessária",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: Text(
                "O aplicativo precisa de acesso à localização para funcionar corretamente. Por favor, conceda a permissão.",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    app_settings.openAppSettings(); // usando o pacote app_settings
                    Navigator.of(context).pop();
                  },
                  child: Text("Abrir configurações"),
                ),
              ],
            );
          },
        );
      }
    }
    iniciarEnvioPeriodico(); // só chama uma vez
  }

  iniciarEnvioPeriodico() {
    if (mounted) {
      debugPrint('iniciarEnvioPeriodico chamado (intervalo: 15s)');
      timer?.cancel();
      timer = Timer.periodic(const Duration(seconds: 15), (Timer t) async {
        debugPrint("Timer de coleta disparado");
        try {
          LocationPermission permission = await Geolocator.checkPermission();
          if (permission == LocationPermission.denied) {
            permissao();
          }

          // A coleta SEMPRE salva no banco local Drift, independente de falhas no OBDII
          final resultado = await coletaEenviaDados(placa, rg);
          final dados = resultado.dados;

          // Geocodificação reversa segura (evita crash se offline ou sem dados)
          String? enderecoFormatado;
          if (dados['latitude'] != null && dados['longitude'] != null) {
            try {
              final lugares = await placemarkFromCoordinates(
                dados['latitude'],
                dados['longitude'],
              );
              if (lugares.isNotEmpty) {
                final l = lugares.first;
                enderecoFormatado = '${l.street ?? ''}, ${l.subLocality ?? ''} - ${l.subAdministrativeArea ?? ''}';
              }
            } catch (_) {
              // Em modo offline a geocodificação reversa falha, mantém o último endereço conhecido
            }
          }

          if (mounted) {
            setState(() {
              latitude = dados['latitude'] ?? latitude;
              longitude = dados['longitude'] ?? longitude;
              if (enderecoFormatado != null) {
                endereco = enderecoFormatado;
              }
              rpm = dados['rpm'];
              velocidade = dados['velocidade'];
              nivelDeCombustivel = dados['nivelDeCombustivel'];
              fluxoDeArEntrada = dados['fluxoDeArEntrada'];
              temperaturaLiqArrefecimento =
                  dados['temperaturaLiqArrefecimento'];
              temperaturaOleo = dados['temperaturaOleo'];
              pressaoColetorAdmissao = dados['pressaoColetorAdmissao'];
              tensaoBateria = dados['tensaoBateria'];
              pressaoCombustivel = dados['pressaoCombustivel'];
              posicaoAcelerador = dados['posicaoAcelerador'];
              numeroIdentificacao = dados['numeroIdentificacao'];
              indicadorTestes = dados['indicadorTestes'];
              nivelEmissao = dados['nivelEmissao'];
              falhas = dados['falhas'];
              airbag = dados['airbag'];
              controleEstabilidade = dados['controleEstabilidade'];
              situacaoEmergencia = dados['situacaoEmergencia'];
              prioridade = dados['prioridade'];
            });
          }

          // Notificação de dados incompletos ou falha no OBDII (sem bloquear a coleta periódica)
          if (resultado.hasWarning && mounted && !_isWarningDialogShowing) {
            if (ModalRoute.of(context)?.isCurrent == true) {
              _isWarningDialogShowing = true;
              showDialog(
                context: context,
                builder:
                    (ctx) => AlertDialog(
                      title: const Text('⚠️ OBDII Desconectado'),
                      content: Text(
                        resultado.obdiiFalhou
                            ? 'Não foi possível ler os dados do veículo pelo OBDII. A localização e outros dados continuam sendo registrados normalmente.'
                            : 'Atenção: alguns dados não puderam ser coletados.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            if (resultado.obdiiFalhou) {
                              Navigator.of(context).pushNamed('/bluetooth');
                            }
                          },
                          child: const Text('Verificar Conexão'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('Continuar'),
                        ),
                      ],
                    ),
              ).then((_) {
                _isWarningDialogShowing = false;
              });
            }
          }
        } catch (e) {
          debugPrint("Erro inesperado no Timer: $e");
        }
      });
    }
  }
}

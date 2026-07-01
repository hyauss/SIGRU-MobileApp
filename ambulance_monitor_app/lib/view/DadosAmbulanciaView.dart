import 'dart:async';

import 'package:ambulance_monitor_app/service/BuildInfoCardService.dart';
import 'package:ambulance_monitor_app/service/ColetaEenviaDadosService.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart' as AppSettings;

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
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>?;
    rg = args?['rg'] ?? "Não informado";
    placa = args?['placa'] ?? "Não informado";

    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset("assets/imagens/ambulancia2_icon.png"),
              ),
              accountName: Text(rg),
              accountEmail: Text(placa),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamed('/home', arguments: {'rg': rg, 'placa': placa});
              },
            ),
            ListTile(
              leading: Icon(Icons.bluetooth),
              title: Text('Bluetooth'),
              onTap: () {
                Navigator.of(context).pushNamed('/bluetooth');
              },
            ),
            ListTile(
              leading: Icon(Icons.medical_information_outlined),
              title: Text('Vítima'),
              onTap: () {
                Navigator.of(context).pushNamed('/vitima');
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {
                Navigator.of(context).pushNamed('/');
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Painel da Ambulância'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.location_on, color: Colors.red),
                title: Text('Localização'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Latitude: ${latitude?.toStringAsFixed(6) ?? '...'}'),
                    Text(
                      'Longitude: ${longitude?.toStringAsFixed(6) ?? '...'}',
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Endereço:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(endereco ?? 'Carregando...'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Dados do Veículo',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                WidgetService.buildInfoCard('RPM', rpm?.toString() ?? '...'),
                WidgetService.buildInfoCard(
                  'Velocidade',
                  '${velocidade ?? 0} km/h',
                ),
                WidgetService.buildInfoCard(
                  'Combustível',
                  '${nivelDeCombustivel?.toStringAsFixed(1) ?? '...'}%',
                ),
                WidgetService.buildInfoCard(
                  'Fluxo ar de entrada',
                  '${fluxoDeArEntrada?.toStringAsFixed(1) ?? '...'}g/s',
                ),
                WidgetService.buildInfoCard(
                  'Temp. Arref.',
                  '${temperaturaLiqArrefecimento ?? 0} ºC',
                ),
                WidgetService.buildInfoCard(
                  'Temp. Óleo',
                  '${temperaturaOleo ?? 0} ºC',
                ),
                WidgetService.buildInfoCard(
                  'Bateria',
                  '${tensaoBateria?.toStringAsFixed(1) ?? '...'} V',
                ),
                WidgetService.buildInfoCard(
                  'Pressão Coletor',
                  '${pressaoColetorAdmissao ?? 0} kPa',
                ),
                WidgetService.buildInfoCard(
                  'Pressão Comb.',
                  '${pressaoCombustivel ?? 0} kPa',
                ),
                WidgetService.buildInfoCard(
                  'Acelerador',
                  '${posicaoAcelerador?.toStringAsFixed(1) ?? '...'}%',
                ),
                WidgetService.buildInfoCard('VIN', numeroIdentificacao?.toString() ?? '...'),
                WidgetService.buildInfoCard('Testes', indicadorTestes?.toString() ?? '...'),
                WidgetService.buildInfoCard('Emissão', '${nivelEmissao?.toStringAsFixed(1) ?? '...'}%'),
                WidgetService.buildInfoCard('Falhas', falhas?.toString() ?? '...'),
                WidgetService.buildInfoCard(
                  'Airbag',
                  airbag != null ? airbag! : 'Inativo',
                ),
                WidgetService.buildInfoCard(
                  'Estabilidade',
                  controleEstabilidade != null ? controleEstabilidade! : 'Desligado',
                ),
              ],
            ),
          ],
        ),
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
                    AppSettings.openAppSettings(); // usando o pacote app_settings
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
      print('iniciarEnvioPeriodico chamado');
      timer?.cancel();
      timer = Timer.periodic(Duration(seconds: 15), (Timer t) async {
        print("Timer disparado");
        try {
          LocationPermission permission = await Geolocator.checkPermission();
          if (permission == LocationPermission.denied) {
            permissao();
          }
          //Pegando Dados
          final dados = await coletaEenviaDados(placa, rg);

          List<Placemark>? lugares;

          if (dados['latitude'] != null && dados['longitude'] != null) {
            lugares = await placemarkFromCoordinates(
              dados['latitude'],
              dados['longitude'],
            );
          }
            setState(() {
              latitude = dados['latitude'];
              longitude = dados['longitude'];
              endereco = lugares![0].toString();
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
          print("Dados: $dados");
        } catch (e) {
          // Verificação de erro do OBDII
          if (mounted) {
            if (ModalRoute.of(context)?.isCurrent == true) {
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: Text('⚠️ OBDII Desconectado'),
                      content: Text(
                        'Não foi possível ler determinado(s) dado(s) do veículo. Verifique a conexão com o OBDII.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pushNamed('/bluetooth');
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
              );
            }
          }
          print("Erro no Timer: $e");
        }
      });
    }
  }
}

import 'dart:async';
import 'dart:convert';

import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/globals.dart' as globals;
import 'package:ambulance_monitor_app/service/LocalizacaoService.dart';
import 'package:ambulance_monitor_app/service/ParseOBDII.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';
import 'package:geolocator/geolocator.dart';

//TODO resolver variaveis idVictim, situacaoEmergencia e prioridade

Future<Map<String, dynamic>> coletaEenviaDados(placa, String rg) async {
  Position posicao = await retornaPosition();
  final latitude = posicao.latitude;
  final longitude = posicao.longitude;

  // Fazer o parse dos dados
  try {
    final parses = await parseOBDII();
    final rpm = parses['rpm'];
    final velocidade = parses['velocidade'];
    final nivelDeCombustivel = parses['nivelDeCombustivel'];
    final fluxoDeArEntrada = parses['fluxoDeArEntrada'];
    final temperaturaLiqArrefecimento = parses['temperaturaLiqArrefecimento'];
    final temperaturaOleo = parses['temperaturaOleo'];
    final pressaoColetorAdmissao = parses['pressaoColetorAdmissao'];
    final tensaoBateria = parses['tensaoBateria'];
    final pressaoCombustivel = parses['pressaoCombustivel'];
    final posicaoAcelerador = parses['posicaoAcelerador'];
    final numeroIdentificacao = parses['numeroIdentificacao'];
    final indicadorTestes = parses['indicadorTestes'];
    final nivelEmissao = parses['nivelEmissao'];
    final falhas = parses['falhas'];
    final airbag = parses['airbag'];
    final controleEstabilidade = parses['controleEstabilidade'];

    final dados = {
      "placaAmbulance": placa,
      "rgSocorrista": rg,
      "idVictim": globals.idVitima,
      "dataHora": DateTime.now().toUtc().toIso8601String(),
      "rpm": rpm,
      "velocidade": velocidade,
      "nivelDeCombustivel": nivelDeCombustivel,
      "fluxoDeArEntrada": fluxoDeArEntrada,
      "temperaturaLiqArrefecimento": temperaturaLiqArrefecimento,
      "temperaturaOleo": temperaturaOleo,
      "pressaoColetorAdmissao": pressaoColetorAdmissao,
      "tensaoBateria": tensaoBateria,
      "pressaoCombustivel": pressaoCombustivel,
      "posicaoAcelerador": posicaoAcelerador,
      "numeroIdentificacao": numeroIdentificacao,
      "indicadorTestes": indicadorTestes,
      "nivelEmissao": nivelEmissao,
      "falhas": falhas,
      "airbag": airbag,
      "controleEstabilidade": controleEstabilidade,
      "latitude": latitude,
      "longitude": longitude,
      "situacaoEmergencia": 0,
    };

    // 1. Salva imediatamente no banco local Drift com política de retenção de 24h
    await AppDatabase.instance.enqueueTelemetry(jsonEncode(dados));

    // 2. Dispara a sincronização em background caso haja conexão ativa
    unawaited(SyncManagerService.instance.flushPendingTelemetry());

    return dados;
  } catch (e) {
    throw Exception("Um dos valores não foi coletado corretamente.");
  }
}

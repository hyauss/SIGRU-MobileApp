import 'dart:async';
import 'dart:convert';

import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/globals.dart' as globals;
import 'package:ambulance_monitor_app/service/LocalizacaoService.dart';
import 'package:ambulance_monitor_app/service/ParseOBDII.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

//TODO resolver variaveis idVictim, situacaoEmergencia e prioridade

/// Resultado da coleta que separa os dados do payload da API dos alertas internos
class TelemetriaResult {
  final Map<String, dynamic> dados;
  final bool obdiiFalhou;
  final bool gpsFalhou;

  TelemetriaResult({
    required this.dados,
    this.obdiiFalhou = false,
    this.gpsFalhou = false,
  });

  bool get hasWarning => obdiiFalhou || gpsFalhou;
}

Future<TelemetriaResult> coletaEenviaDados(dynamic placa, String rg) async {
  double? latitude;
  double? longitude;
  bool gpsFalhou = false;

  // 1. Tenta obter a localização GPS (com fallback para a última posição conhecida)
  try {
    Position posicao = await retornaPosition().timeout(const Duration(seconds: 4));
    latitude = posicao.latitude;
    longitude = posicao.longitude;
  } catch (e) {
    debugPrint("[ColetaEenviaDados] Erro ao obter posição GPS atual: $e");
    gpsFalhou = true;
    try {
      Position? lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null) {
        latitude = lastKnown.latitude;
        longitude = lastKnown.longitude;
      }
    } catch (_) {}
  }

  // 2. Tenta fazer a leitura dos sensores OBDII
  Map<String, dynamic> parses = {};
  bool obdiiFalhou = false;

  try {
    parses = await parseOBDII();
  } catch (e) {
    debugPrint("[ColetaEenviaDados] Aviso: Falha ao ler OBDII: $e");
    obdiiFalhou = true;
  }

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

  // 3. Payload estritamente compatível com o backend (/ambulanceTracking)
  // NENHUM campo adicional é inserido neste Map para garantir compatibilidade total
  final dados = <String, dynamic>{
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

  // 4. Salva SEMPRE no banco local Drift apenas o payload oficial esperado pelo servidor
  try {
    await AppDatabase.instance.enqueueTelemetry(jsonEncode(dados));
    unawaited(SyncManagerService.instance.flushPendingTelemetry());
  } catch (e) {
    debugPrint("[ColetaEenviaDados] Erro ao enfileirar telemetria no Drift: $e");
  }

  // Retorna os dados e as flags de aviso separadamente para uso da UI
  return TelemetriaResult(
    dados: dados,
    obdiiFalhou: obdiiFalhou,
    gpsFalhou: gpsFalhou,
  );
}

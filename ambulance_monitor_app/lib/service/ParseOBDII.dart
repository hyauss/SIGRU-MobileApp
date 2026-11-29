import 'package:ambulance_monitor_app/controller/obdii_controller.dart';
import 'package:flutter/foundation.dart';

/// Função principal que coleta e interpreta os dados do OBDII
Future<Map<String, dynamic>> parseOBDII() async {
  final controlador = OBDIIController.instance;

  Future<T?> tryParse<T>(
    Future<String> Function() getter,
    T Function(String) parser,
    String nome,
  ) async {
    try {
      final raw = await getter();
      if (raw == 'NO_DATA') return null;
      debugPrint('[PARSER] Dado obtido "$nome');
      return parser(raw);
    } catch (e) {
      throw Exception('[OBDII] Erro ao obter "$nome": $e');
    }
  }

  final rpm = await tryParse(controlador.getRPM, parseRPM, 'RPM');
  final velocidade = await tryParse(
    controlador.getVelocidade,
    parseVelocidade,
    'Velocidade',
  );
  final nivelCombustivel = await tryParse(
    controlador.getNivelCombustivel,
    parseNivelCombustivel,
    'Nível de Combustível',
  );
  final fluxoArEntrada = await tryParse(
    controlador.getFluxoArEntrada,
    parseFluxoAr,
    'Fluxo de Ar',
  );
  final tempLiq = await tryParse(
    controlador.getTemperaturaLiqArrefecimento,
    parseTempLiqArrefecimento,
    'Temp Líq. Arrefecimento',
  );
  final tempOleo = await tryParse(
    controlador.getTemperaturaOleo,
    parseTempOleo,
    'Temp Óleo',
  );
  final pressaoColetor = await tryParse(
    controlador.getPressaoColetorAdmissao,
    parsePressaoColetor,
    'Pressão Coletor',
  );
  final tensaoBateria = await tryParse(
    controlador.getTensaoBateria,
    parseTensaoBateria,
    'Tensão Bateria',
  );
  final pressaoCombustivel = await tryParse(
    controlador.getPressaoCombustivel,
    parsePressaoCombustivel,
    'Pressão Combustível',
  );
  final posAcelerador = await tryParse(
    controlador.getPosicaoAcelerador,
    parsePosicaoAcelerador,
    'Posição Acelerador',
  );
  final vin = await tryParse(
    controlador.getNumeroIdentificacaoVIN,
    parseVIN,
    'VIN',
  );
  final indicadorTestes = await tryParse(
    controlador.getIndicadorTestes,
    parseTestes,
    'Indicador de Testes',
  );
  final nivelEmissao = await tryParse(
    controlador.getNivelEmissao,
    parseNivelEmissao,
    'Nível de Emissão',
  );
  final falhas = await tryParse(controlador.getFalhas, parseFalhas, 'Falhas');
  final mil = indicadorTestes?['milOn'] == true ? 'acesa' : 'apagada';

  return {
    'rpm': rpm,
    'velocidade': velocidade,
    'nivelCombustivel': nivelCombustivel,
    'fluxoArEntrada': fluxoArEntrada,
    'temperaturaLiqArrefecimento': tempLiq,
    'temperaturaOleo': tempOleo,
    'pressaoColetorAdmissao': pressaoColetor,
    'tensaoBateria': tensaoBateria,
    'pressaoCombustivel': pressaoCombustivel,
    'posicaoAcelerador': posAcelerador,
    'numeroIdentificacao': vin,
    'indicadorTestes': 'MIL: $mil, DTCs armazenados: ${indicadorTestes?['dtcCount']}',
    'nivelEmissao': nivelEmissao,
    'falhas': 'Falhas detectadas: ${falhas?.join(', ')}',
    'airbagStatus': 'NPadronizado',
    'controleEstabilidadeStatus': 'NPadronizado',
  };
}

/// Funções auxiliares para interpretar a resposta OBDII

/// RPM (PID 010C): ((A * 256) + B) / 4
int? parseRPM(String rawResponse) {
  final cleaned = rawResponse.replaceAll(RegExp(r'[\r\n\s>]'), '');

  // Procura a primeira ocorrência da resposta esperada para RPM: 410C
  final index = cleaned.indexOf('410C');
  if (index == -1 || index + 6 >= cleaned.length) return null;

  try {
    // Extrai os dois bytes seguintes ao 410C
    final byteA = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    final byteB = int.parse(cleaned.substring(index + 6, index + 8), radix: 16);

    return ((byteA * 256) + byteB) ~/ 4;
  } catch (e) {
    throw Exception(e);
  }
}

int? parseVelocidade(String rawResponse) {
  final cleaned = rawResponse.replaceAll(RegExp(r'[\r\n\s>]'), '');

  // Localiza a primeira ocorrência da resposta 410D
  final index = cleaned.indexOf('410D');
  if (index == -1 || index + 4 >= cleaned.length) return null;

  try {
    final byteHex = cleaned.substring(index + 4, index + 6);
    return int.parse(byteHex, radix: 16);
  } catch (e) {
    throw Exception(e);
  }
}

double? parseNivelCombustivel(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('412F');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return (a * 100) / 255;
  } catch (e) {
    throw Exception(e);
  }
}

double? parseFluxoAr(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4110');
  if (index == -1 || index + 8 > cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    final b = int.parse(cleaned.substring(index + 6, index + 8), radix: 16);
    return ((a * 256) + b) / 100;
  } catch (e) {
    throw Exception(e);
  }
}

int? parseTempLiqArrefecimento(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4105');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final temp = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return temp - 40;
  } catch (e) {
    throw Exception(e);
  }
}

int? parseTempOleo(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('415C');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final temp = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return temp - 40;
  } catch (e) {
    throw Exception(e);
  }
}

int? parsePressaoColetor(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('410B');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    return int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
  } catch (e) {
    throw Exception(e);
  }
}

double? parseTensaoBateria(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4142');
  if (index == -1 || index + 8 > cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    final b = int.parse(cleaned.substring(index + 6, index + 8), radix: 16);
    return ((a * 256) + b) / 1000;
  } catch (e) {
    throw Exception(e);
  }
}

int? parsePressaoCombustivel(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('410A');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return a * 3;
  } catch (e) {
    throw Exception(e);
  }
}

double? parsePosicaoAcelerador(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4111');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return (a * 100) / 255;
  } catch (e) {
    throw Exception(e);
  }
}

String? parseVIN(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final vinMatches = RegExp(
    r'4902\d{2}((?:[0-9A-F]{2}){1,})',
  ).allMatches(cleaned);

  if (vinMatches.isEmpty) return null;

  final buffer = StringBuffer();
  for (final match in vinMatches) {
    final hexString = match.group(1)!;
    for (var i = 0; i < hexString.length; i += 2) {
      final byte = int.parse(hexString.substring(i, i + 2), radix: 16);
      buffer.write(String.fromCharCode(byte));
    }
  }

  return buffer.toString();
}

List<String>? parseFalhas(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('43');
  if (index == -1 || index + 4 >= cleaned.length) return null;

  try {
    // Extraí tudo após '43' como hex puro
    final dtcData = cleaned.substring(index + 2);

    final dtcs = <String>[];
    for (int i = 0; i + 4 <= dtcData.length; i += 4) {
      final byte1 = int.parse(dtcData.substring(i, i + 2), radix: 16);
      final byte2 = int.parse(dtcData.substring(i + 2, i + 4), radix: 16);

      // Fim da lista (00 00 indica ausência de DTCs adicionais)
      if (byte1 == 0 && byte2 == 0) break;

      final typeBits = (byte1 & 0xC0) >> 6;
      final type = switch (typeBits) {
        0 => 'P',
        1 => 'C',
        2 => 'B',
        3 => 'U',
        _ => '?',
      };

      final code =
          type +
          ((byte1 & 0x3F) >> 4).toRadixString(16).toUpperCase() +
          (byte1 & 0x0F).toRadixString(16).toUpperCase() +
          byte2.toRadixString(16).padLeft(2, '0').toUpperCase();

      dtcs.add(code);
    }

    return dtcs;
  } catch (e) {
    throw Exception(e);
  }
}

double? parseNivelEmissao(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4104');
  if (index == -1 || index + 4 >= cleaned.length) return null;
  try {
    final a = int.parse(cleaned.substring(index + 4, index + 6), radix: 16);
    return (a * 100) / 255;
  } catch (e) {
    throw Exception(e);
  }
}

Map<String, dynamic>? parseTestes(String? rawResponse) {
  final cleaned = rawResponse?.replaceAll(RegExp(r'[\r\n\s>]'), '') ?? '';
  final index = cleaned.indexOf('4101');
  if (index == -1 || index + 4 >= cleaned.length) return null;

  try {
    final byteHex = cleaned.substring(index + 4, index + 6);
    final byte = int.parse(byteHex, radix: 16);
    final milOn = (byte & 0x80) != 0;
    final dtcCount = byte & 0x7F;

    return {'milOn': milOn, 'dtcCount': dtcCount};
  } catch (e) {
    throw Exception(e);
  }
}
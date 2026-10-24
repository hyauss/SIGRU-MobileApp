import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

class CRUService {
  final TokenService tokenService;
  WebSocketChannel? _channel;

  CRUService({TokenService? tokenService})
      : tokenService = tokenService ?? TokenService();

  Future<Stream<OccurrenceModel>> connect([String? ambulanceId]) async {
    final token = await SecureStorage.getToken();
    if (token == null) {
      throw Exception('Token não encontrado no SecureStorage.');
    }
    final placa = ambulanceId ?? tokenService.ambulancePlatefromToken(token);
    await _channel?.sink.close();
    _channel = null;
    _channel = WebSocketChannel.connect(
      Uri.parse(
        '${ApiConfig.wsUrl}/ws/ambulance/$placa?token=$token',
      ),
    );

    try {
      await _channel!.ready;
    } catch (e) {
      await _channel?.sink.close();
      _channel = null;
      rethrow;
    }

    return _channel!.stream
      .map<OccurrenceModel?>((message) {
        final Map<String, dynamic> json = Map<String, dynamic>.from(
          jsonDecode(message),
        );

        if (json['tipo'] == 'AMBULANCIA_LIBERADA_RO') {
          onAmbulanceReleased?.call();
          return null;
        }

        return OccurrenceModel.fromJson(json);
      })
      .where((occurrence) => occurrence != null)
      .cast<OccurrenceModel>();
  }

  Future<OccurrenceModel?> getOccurrenceByPlate([String? ambulancePlate]) async {
    final token = await SecureStorage.getToken();
    if (token == null) {
      throw Exception('Token não encontrado no SecureStorage.');
    }

    final placa = ambulancePlate ?? tokenService.ambulancePlatefromToken(token);
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/byPlaca/$placa');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return OccurrenceModel.fromJson(json);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception(
          'Erro ao buscar ocorrência pela placa: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao realizar busca de ocorrência: $e');
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }

  void Function()? onAmbulanceReleased;

    //TODO: Tem protocolo quando eu dou report numa inability?
    Future<void> reportInability(String motive) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'inability': motive}),
      );
      if (response.statusCode == 200) {
        return;
      }else{
        throw Exception(
        'Erro ao atualizar reportInability: ${response.statusCode}',
      );
      }
    } catch (e) {
      throw Exception('Erro ao realizar atualização de reportInability: $e');
    }
  }

  Future<void> updatePatients(List<PatientModel> patients) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'victims': patients.map((p) => p.toJson()).toList(),
        }),
      );

      if (response.statusCode == 200) {
        return;
      } else {
        throw Exception(
          'Erro ao atualizar pacientes da ocorrência: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao atualizar pacientes da ocorrência: $e');
    }
  }

  Future<void> cancelarOcorrencia({
    required String motivo,
    required String descricao,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'cancelamento': {
            'motivo': motivo,
            'descricao': descricao,
          },
          'status': 'CANCELADA',
          'occurrenceType': 'CANCELLED',
        }),
      );

      if (response.statusCode == 200) {
        return;
      } else {
        throw Exception(
          'Erro ao cancelar ocorrência: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao cancelar ocorrência: $e');
    }
  }

  Future<void> completeTriage(List<PatientModel> patients) async {
    final token = await SecureStorage.getToken();

    if (token == null) {
      throw Exception('Token não encontrado.');
    }

    final response = await http.patch(
      Uri.parse('${ApiConfig.baseUrl}/occurrence/patch'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'victims': patients.map((p) => p.toJson()).toList(),
        'triageCompleted': true,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Erro ao finalizar triagem: ${response.statusCode}',
      );
    }
  }

  /// Registra o abandono de cena pela vítima.
  ///
  /// Envia a descrição obrigatória ao backend, que encerra
  /// a ocorrência e disponibiliza a ambulância.
  Future<void> abandonScene({
    required String occurrenceId,
    required String motivo,
  }) async {
    final token = await SecureStorage.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token não encontrado.');
    }

    final descricao = motivo.trim();

    if (descricao.isEmpty) {
      throw Exception('Explique o acontecimento.');
    }

    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/$occurrenceId/abandonar-cena',
    );

    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'descricao': descricao,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Erro ao registrar abandono de cena: '
        '${response.statusCode} - ${response.body}',
      );
    }
  }
}
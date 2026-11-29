import 'dart:async';
import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:flutter/foundation.dart';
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
          SecureStorage.clearOccurrence();
          return null;
        }

        // Salva cache da ocorrência para uso offline
        SecureStorage.saveOccurrence(message);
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
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        await SecureStorage.saveOccurrence(response.body);
        final json = jsonDecode(response.body);
        return OccurrenceModel.fromJson(json);
      } else if (response.statusCode == 404) {
        await SecureStorage.clearOccurrence();
        return null;
      } else {
        throw Exception(
          'Erro ao buscar ocorrência pela placa: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('[CRUService] Erro de rede ao buscar ocorrência: $e. Consultando cache local...');
      final cached = await SecureStorage.getCachedOccurrence();
      if (cached != null) {
        try {
          return OccurrenceModel.fromJson(jsonDecode(cached));
        } catch (_) {}
      }
      return null;
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }

  void Function()? onAmbulanceReleased;

  Future<void> reportInability(String motive) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');
    final token = await SecureStorage.getToken();
    final bodyJson = jsonEncode({'inability': motive});

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: bodyJson,
      ).timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        return;
      } else {
        throw Exception(
          'Erro ao atualizar reportInability: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('[CRUService] Falha ao reportar incapacidade. Enfileirando offline: $e');
      await AppDatabase.instance.enqueueAction(
        actionType: 'REPORT_INABILITY',
        endpoint: '/occurrence/patch',
        httpMethod: 'PATCH',
        payload: bodyJson,
      );
      unawaited(SyncManagerService.instance.flushPendingActions());
    }
  }

  Future<void> updatePatients(List<PatientModel> patients) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');
    final token = await SecureStorage.getToken();
    final bodyJson = jsonEncode({
      'victims': patients.map((p) => p.toJson()).toList(),
    });

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: bodyJson,
      ).timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        return;
      } else {
        throw Exception(
          'Erro ao atualizar pacientes da ocorrência: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('[CRUService] Falha de rede ao atualizar pacientes. Enfileirando offline: $e');
      await AppDatabase.instance.enqueueAction(
        actionType: 'UPDATE_PATIENTS',
        endpoint: '/occurrence/patch',
        httpMethod: 'PATCH',
        payload: bodyJson,
      );
      unawaited(SyncManagerService.instance.flushPendingActions());
    }
  }

  Future<void> cancelarOcorrencia({
    required String motivo,
    required String descricao,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');
    final token = await SecureStorage.getToken();
    final bodyJson = jsonEncode({
      'cancelamento': {
        'motivo': motivo,
        'descricao': descricao,
      },
      'status': 'CANCELADA',
      'occurrenceType': 'CANCELLED',
    });

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: bodyJson,
      ).timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        await SecureStorage.clearOccurrence();
        return;
      } else {
        throw Exception(
          'Erro ao cancelar ocorrência: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('[CRUService] Falha de rede ao cancelar ocorrência. Enfileirando offline: $e');
      await AppDatabase.instance.enqueueAction(
        actionType: 'CANCEL_OCCURRENCE',
        endpoint: '/occurrence/patch',
        httpMethod: 'PATCH',
        payload: bodyJson,
      );
      await SecureStorage.clearOccurrence();
      unawaited(SyncManagerService.instance.flushPendingActions());
    }
  }

  Future<void> completeTriage(List<PatientModel> patients) async {
    final token = await SecureStorage.getToken();
    final bodyJson = jsonEncode({
      'victims': patients.map((p) => p.toJson()).toList(),
      'triageCompleted': true,
    });

    try {
      final response = await http.patch(
        Uri.parse('${ApiConfig.baseUrl}/occurrence/patch'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: bodyJson,
      ).timeout(const Duration(seconds: 6));

      if (response.statusCode != 200) {
        throw Exception(
          'Erro ao finalizar triagem: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('[CRUService] Falha de rede ao finalizar triagem. Enfileirando offline: $e');
      await AppDatabase.instance.enqueueAction(
        actionType: 'COMPLETE_TRIAGE',
        endpoint: '/occurrence/patch',
        httpMethod: 'PATCH',
        payload: bodyJson,
      );
      unawaited(SyncManagerService.instance.flushPendingActions());
    }
  }

  /// Registra o abandono de cena pela vítima.
  Future<void> abandonScene({
    required String occurrenceId,
    required String motivo,
  }) async {
    final token = await SecureStorage.getToken();
    final descricao = motivo.trim();

    if (descricao.isEmpty) {
      throw Exception('Explique o acontecimento.');
    }

    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/$occurrenceId/abandonar-cena',
    );
    final bodyJson = jsonEncode({
      'descricao': descricao,
    });

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: bodyJson,
      ).timeout(const Duration(seconds: 6));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          'Erro ao registrar abandono de cena: '
          '${response.statusCode} - ${response.body}',
        );
      }
      await SecureStorage.clearOccurrence();
    } catch (e) {
      debugPrint('[CRUService] Falha de rede ao abandonar cena. Enfileirando offline: $e');
      await AppDatabase.instance.enqueueAction(
        actionType: 'ABANDON_SCENE',
        endpoint: '/occurrence/$occurrenceId/abandonar-cena',
        httpMethod: 'PATCH',
        payload: bodyJson,
      );
      await SecureStorage.clearOccurrence();
      unawaited(SyncManagerService.instance.flushPendingActions());
    }
  }
}

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/core/network/network_info.dart';

/// Orquestrador central de sincronização offline
class SyncManagerService {
  final AppDatabase db;
  final NetworkInfo networkInfo;
  final http.Client client;

  bool _isSyncing = false;
  StreamSubscription? _connectivitySubscription;
  Timer? _periodicSyncTimer;

  static final SyncManagerService instance = SyncManagerService(
    db: AppDatabase.instance,
    networkInfo: NetworkInfo(),
    client: http.Client(),
  );

  SyncManagerService({
    required this.db,
    required this.networkInfo,
    required this.client,
  });

  /// Inicia monitoramento contínuo de rede e tentativas periódicas de sync
  void initialize() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = networkInfo.onConnectivityChanged.listen((_) async {
      final online = await networkInfo.isConnected;
      if (online) {
        debugPrint('[SyncManager] Conexão restabelecida. Disparando sincronização...');
        flushAll();
      }
    });

    _periodicSyncTimer?.cancel();
    // A cada 30 segundos, tenta drenar itens pendentes caso haja rede
    _periodicSyncTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      flushAll();
    });
  }

  void dispose() {
    _connectivitySubscription?.cancel();
    _periodicSyncTimer?.cancel();
  }

  /// Drena ações críticas e telemetria acumulada
  Future<void> flushAll() async {
    if (_isSyncing) return;
    _isSyncing = true;

    try {
      final online = await networkInfo.isConnected;
      if (!online) return;

      // 1. Prioridade máxima: Ações críticas de negócio (Status, Triagem, etc.)
      await flushPendingActions();

      // 2. Telemetria contínua (GPS + OBDII)
      await flushPendingTelemetry();
    } catch (e) {
      debugPrint('[SyncManager] Erro durante sincronização: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// Drena o buffer de telemetria
  Future<void> flushPendingTelemetry() async {
    // Processa em fatias de até 30 registros por vez para evitar sobrecarga
    final batch = await db.peekTelemetryBatch(limit: 30);
    if (batch.isEmpty) return;

    final token = await SecureStorage.getToken();
    final url = Uri.parse('${ApiConfig.baseUrl}/ambulanceTracking');
    final successfulIds = <int>[];

    for (final record in batch) {
      try {
        final response = await client.post(
          url,
          headers: {
            'Content-Type': 'application/json',
            if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
          },
          body: record.payload,
        ).timeout(const Duration(seconds: 5));

        if (response.statusCode >= 200 && response.statusCode < 300) {
          successfulIds.add(record.id);
        } else {
          debugPrint('[SyncManager] Falha no envio do registro ${record.id}: status ${response.statusCode}');
        }
      } catch (e) {
        debugPrint('[SyncManager] Interrompendo envio de telemetria devido à falha de rede: $e');
        // Se a rede caiu durante o loop, interrompe para não desperdiçar bateria
        break;
      }
    }

    if (successfulIds.isNotEmpty) {
      await db.deleteTelemetryBatch(successfulIds);
      debugPrint('[SyncManager] Sincronizados com sucesso ${successfulIds.length} registros de telemetria.');
    }
  }

  /// Drena a fila de ações críticas (Outbox FIFO)
  Future<void> flushPendingActions() async {
    final actions = await db.getPendingActions();
    if (actions.isEmpty) return;

    final token = await SecureStorage.getToken();

    for (final action in actions) {
      try {
        final url = Uri.parse('${ApiConfig.baseUrl}${action.endpoint}');
        http.Response response;

        final headers = {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        };

        if (action.httpMethod.toUpperCase() == 'PATCH') {
          response = await client.patch(url, headers: headers, body: action.payload)
              .timeout(const Duration(seconds: 8));
        } else if (action.httpMethod.toUpperCase() == 'POST') {
          response = await client.post(url, headers: headers, body: action.payload)
              .timeout(const Duration(seconds: 8));
        } else {
          continue;
        }

        if (response.statusCode >= 200 && response.statusCode < 300) {
          await db.deleteAction(action.id);
          debugPrint('[SyncManager] Ação [${action.actionType}] sincronizada com sucesso.');
        } else {
          debugPrint('[SyncManager] Ação [${action.actionType}] retornou status ${response.statusCode}.');
          break; // Preserva a ordem estrita (FIFO)
        }
      } catch (e) {
        debugPrint('[SyncManager] Interrompendo envio de ações devido à queda de rede: $e');
        break;
      }
    }
  }
}

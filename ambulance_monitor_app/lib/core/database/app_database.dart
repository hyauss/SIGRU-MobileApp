import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [TelemetryQueue, ActionQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  // Singleton instance para fácil acesso nos serviços/repositórios
  static final AppDatabase instance = AppDatabase();

  @override
  int get schemaVersion => 1;

  /// Limites da política de retenção (Máximo 24 horas)
  static const int maxRetentionHours = 24;
  static const int maxTelemetryQueueSize = 5760; // 24h a 1 amostra a cada 15 segundos

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'ambulance_monitor_db');
  }

  // ==========================================
  // OPERAÇÕES DO BUFFER DE TELEMETRIA
  // ==========================================

  /// Insere uma nova leitura de telemetria no buffer e aplica a política de retenção
  Future<int> enqueueTelemetry(String payloadJson) async {
    final insertedId = await into(telemetryQueue).insert(
      TelemetryQueueCompanion.insert(payload: payloadJson),
    );

    // Limpa registros expirados ou excedentes
    await pruneOldTelemetry();

    return insertedId;
  }

  /// Busca os N registros mais antigos (FIFO) para envio em lote
  Future<List<TelemetryQueueData>> peekTelemetryBatch({int limit = 30}) {
    return (select(telemetryQueue)
          ..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.asc)])
          ..limit(limit))
        .get();
  }

  /// Remove os itens após envio com sucesso ao backend
  Future<int> deleteTelemetryBatch(List<int> ids) {
    if (ids.isEmpty) return Future.value(0);
    return (delete(telemetryQueue)..where((t) => t.id.isIn(ids))).go();
  }

  /// Stream reativa com a contagem de itens pendentes de envio
  Stream<int> watchPendingTelemetryCount() {
    final countExp = telemetryQueue.id.count();
    final query = selectOnly(telemetryQueue)..addColumns([countExp]);
    return query.map((row) => row.read(countExp) ?? 0).watchSingle();
  }

  /// Política de Retenção: Remove registros com mais de 24 horas ou que excedam o teto FIFO
  Future<void> pruneOldTelemetry() async {
    final cutoffTime = DateTime.now().toUtc().subtract(
          const Duration(hours: maxRetentionHours),
        );

    // 1. Remove qualquer item mais antigo que 24 horas
    await (delete(telemetryQueue)..where((t) => t.createdAt.isSmallerThanValue(cutoffTime))).go();

    // 2. Garante que a contagem total não ultrapasse o limite de 5.760 registros
    final countExp = telemetryQueue.id.count();
    final countQuery = selectOnly(telemetryQueue)..addColumns([countExp]);
    final totalCount = await countQuery.map((row) => row.read(countExp) ?? 0).getSingle();

    if (totalCount > maxTelemetryQueueSize) {
      final excess = totalCount - maxTelemetryQueueSize;
      // Busca os IDs dos registros mais antigos que excedem o limite
      final oldestToPrune = await (select(telemetryQueue)
            ..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.asc)])
            ..limit(excess))
          .get();

      if (oldestToPrune.isNotEmpty) {
        final idsToDelete = oldestToPrune.map((e) => e.id).toList();
        await (delete(telemetryQueue)..where((t) => t.id.isIn(idsToDelete))).go();
      }
    }
  }

  // ==========================================
  // OPERAÇÕES DA FILA DE AÇÕES CRÍTICAS (OUTBOX)
  // ==========================================

  Future<int> enqueueAction({
    required String actionType,
    required String endpoint,
    required String httpMethod,
    required String payload,
  }) {
    return into(actionQueue).insert(
      ActionQueueCompanion.insert(
        actionType: actionType,
        endpoint: endpoint,
        httpMethod: httpMethod,
        payload: payload,
      ),
    );
  }

  Future<List<ActionQueueData>> getPendingActions() {
    return (select(actionQueue)
          ..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.asc)]))
        .get();
  }

  Future<int> deleteAction(int id) {
    return (delete(actionQueue)..where((t) => t.id.equals(id))).go();
  }

  /// Stream reativa com a contagem de ações pendentes na fila Outbox
  Stream<int> watchPendingActionsCount() {
    final countExp = actionQueue.id.count();
    final query = selectOnly(actionQueue)..addColumns([countExp]);
    return query.map((row) => row.read(countExp) ?? 0).watchSingle();
  }
}

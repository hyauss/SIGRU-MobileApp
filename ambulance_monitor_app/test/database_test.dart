import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:ambulance_monitor_app/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('Deve enfileirar telemetria e buscar lote corretamente', () async {
    await db.enqueueTelemetry('{"placa": "ABC-1234", "velocidade": 60}');
    await db.enqueueTelemetry('{"placa": "ABC-1234", "velocidade": 65}');

    final batch = await db.peekTelemetryBatch(limit: 10);
    expect(batch.length, 2);
    expect(batch[0].payload, contains('"velocidade": 60'));
    expect(batch[1].payload, contains('"velocidade": 65'));

    // Remove primeiro registro
    await db.deleteTelemetryBatch([batch[0].id]);

    final remaining = await db.peekTelemetryBatch(limit: 10);
    expect(remaining.length, 1);
    expect(remaining[0].id, batch[1].id);
  });

  test('Deve enfileirar ações críticas na fila Outbox e remover após sync', () async {
    final id = await db.enqueueAction(
      actionType: 'UPDATE_STATUS',
      endpoint: '/ambulance/patch',
      httpMethod: 'PATCH',
      payload: '{"status": "available"}',
    );

    final pending = await db.getPendingActions();
    expect(pending.length, 1);
    expect(pending[0].id, id);
    expect(pending[0].actionType, 'UPDATE_STATUS');

    await db.deleteAction(id);
    final afterDelete = await db.getPendingActions();
    expect(afterDelete.isEmpty, true);
  });
}

import 'package:drift/drift.dart';

/// Tabela de buffer de telemetria contínua (GPS + sensores OBDII)
class TelemetryQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get payload => text()(); // JSON serializado com GPS + OBDII
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get retries => integer().withDefault(const Constant(0))();
}

/// Tabela Outbox para ações críticas de negócio (Status, Triagem de Pacientes, etc.)
class ActionQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get actionType => text()(); // Ex: 'UPDATE_STATUS', 'COMPLETE_TRIAGE'
  TextColumn get endpoint => text()();   // Rota da API (ex: '/occurrence/patch')
  TextColumn get httpMethod => text()(); // 'PATCH', 'POST'
  TextColumn get payload => text()();    // JSON do corpo da requisição
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

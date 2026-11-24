import 'dart:async';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/core/network/network_info.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';

/// Cliente HTTP simulado que permite alternar entre online e offline
class FakeHttpClient extends http.BaseClient {
  bool isOnline = true;
  final List<http.Request> sentRequests = [];

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (!isOnline) {
      throw http.ClientException('Sem conexão com a internet (Simulação de Queda de Rede)');
    }

    if (request is http.Request) {
      sentRequests.add(request);
    }

    // Resposta padrão 200 OK do backend
    final responseBytes = utf8.encode('true');
    return http.StreamedResponse(
      Stream.value(responseBytes),
      200,
      contentLength: responseBytes.length,
      headers: {'content-type': 'application/json'},
    );
  }
}

/// Monitor de rede simulado
class FakeNetworkInfo implements NetworkInfo {
  bool _online = true;
  final _connectivityController = StreamController<List<ConnectivityResult>>.broadcast();

  void setOnline(bool value) {
    _online = value;
    _connectivityController.add(value ? [ConnectivityResult.wifi] : [ConnectivityResult.none]);
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged => _connectivityController.stream;

  @override
  Future<bool> get isConnected async => _online;

  void dispose() {
    _connectivityController.close();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  FlutterSecureStorage.setMockInitialValues({'auth_token': 'fake_test_token'});

  late AppDatabase db;
  late FakeHttpClient fakeHttpClient;
  late FakeNetworkInfo fakeNetworkInfo;
  late SyncManagerService syncManager;

  setUp(() {
    // 1. Cria o banco Drift em memória isolado para cada teste
    db = AppDatabase(NativeDatabase.memory());
    fakeHttpClient = FakeHttpClient();
    fakeNetworkInfo = FakeNetworkInfo();

    // 2. Cria o SyncManager com os mocks
    syncManager = SyncManagerService(
      db: db,
      networkInfo: fakeNetworkInfo,
      client: fakeHttpClient,
    );
  });

  tearDown(() async {
    syncManager.dispose();
    fakeNetworkInfo.dispose();
    await db.close();
  });

  test('Simulação Completa: Queda de rede -> Coleta Offline -> Reconexão -> Sincronização em Lote', () async {
    // -------------------------------------------------------------
    // CENÁRIO 1: AMBULÂNCIA ENTRA EM ZONA DE SOMBRA (OFFLINE)
    // -------------------------------------------------------------
    fakeNetworkInfo.setOnline(false);
    fakeHttpClient.isOnline = false;

    // Simula 3 coletas periódicas de GPS + OBDII pelo ColetaEenviaDadosService
    await db.enqueueTelemetry(jsonEncode({
      'placa': 'BRA2E19',
      'velocidade': 72,
      'rpm': 2400,
      'latitude': -23.5505,
      'longitude': -46.6333,
      'dataHora': DateTime.now().toUtc().toIso8601String(),
    }));

    await db.enqueueTelemetry(jsonEncode({
      'placa': 'BRA2E19',
      'velocidade': 80,
      'rpm': 2600,
      'latitude': -23.5510,
      'longitude': -46.6340,
      'dataHora': DateTime.now().toUtc().toIso8601String(),
    }));

    await db.enqueueTelemetry(jsonEncode({
      'placa': 'BRA2E19',
      'velocidade': 0,
      'rpm': 850,
      'latitude': -23.5520,
      'longitude': -46.6350,
      'dataHora': DateTime.now().toUtc().toIso8601String(),
    }));

    // Simula 1 ação crítica do socorrista (Atualizar Status da Ambulância para NO_LOCAL)
    await db.enqueueAction(
      actionType: 'SET_AVAILABILITY',
      endpoint: '/ambulance/patch',
      httpMethod: 'PATCH',
      payload: jsonEncode({'status': 'atScene'}),
    );

    // Tenta sincronizar enquanto está offline (simula o disparo do timer ou do serviço)
    await syncManager.flushAll();

    // VALIDAÇÃO 1: Nada deve ter saído pela rede e tudo deve estar seguro no Drift
    expect(fakeHttpClient.sentRequests.isEmpty, true, reason: 'Nenhuma requisição de rede deveria ter sido feita offline.');

    final telemetriasNoBanco = await db.peekTelemetryBatch(limit: 10);
    expect(telemetriasNoBanco.length, 3, reason: 'Todos os 3 pacotes de telemetria devem estar salvos no SQLite.');

    final acoesNoBanco = await db.getPendingActions();
    expect(acoesNoBanco.length, 1, reason: 'A ação de atualização de status deve estar salva na fila Outbox.');
    expect(acoesNoBanco.first.actionType, 'SET_AVAILABILITY');

    // -------------------------------------------------------------
    // CENÁRIO 2: A AMBULÂNCIA RECUPERA O SINAL 4G/WIFI (ONLINE)
    // -------------------------------------------------------------
    fakeNetworkInfo.setOnline(true);
    fakeHttpClient.isOnline = true;

    // Dispara a sincronização pós-reconexão
    await syncManager.flushAll();

    // VALIDAÇÃO 2: Todas as requisições foram enviadas ao backend na ordem correta
    expect(fakeHttpClient.sentRequests.length, 4, reason: '1 ação crítica + 3 telemetrias enviadas');

    // Valida que a ação crítica de negócio foi enviada PRIMEIRO (Prioridade do Outbox)
    expect(fakeHttpClient.sentRequests.first.url.path, contains('/ambulance/patch'));
    expect(fakeHttpClient.sentRequests.first.body, contains('atScene'));

    // Valida que as telemetrias foram enviadas em seguida
    expect(fakeHttpClient.sentRequests[1].url.path, contains('/ambulanceTracking'));

    // VALIDAÇÃO 3: O buffer local foi completamente drenado (fila vazia)
    final telemetriasRestantes = await db.peekTelemetryBatch(limit: 10);
    expect(telemetriasRestantes.isEmpty, true, reason: 'O buffer de telemetria deve ser esvaziado após o envio.');

    final acoesRestantes = await db.getPendingActions();
    expect(acoesRestantes.isEmpty, true, reason: 'A fila de ações críticas deve ser esvaziada após o envio.');
  });

  test('Simulação de Queda de Rede durante a transmissão (Resiliência Parcial)', () async {
    // Insere 2 registros no banco
    await db.enqueueTelemetry(jsonEncode({'id_teste': 1, 'velocidade': 40}));
    await db.enqueueTelemetry(jsonEncode({'id_teste': 2, 'velocidade': 50}));

    // Simula que a rede estava online para o primeiro item, mas caiu durante o processo
    final customFakeClient = FakeFlakyClient(failAfterRequests: 1);

    final flakySyncManager = SyncManagerService(
      db: db,
      networkInfo: fakeNetworkInfo,
      client: customFakeClient,
    );

    fakeNetworkInfo.setOnline(true);

    // Dispara sincronização
    await flakySyncManager.flushPendingTelemetry();

    // O primeiro registro foi enviado e removido; o segundo permaneceu seguro no banco
    final restantes = await db.peekTelemetryBatch(limit: 10);
    expect(restantes.length, 1);
    final payloadRestante = jsonDecode(restantes.first.payload);
    expect(payloadRestante['id_teste'], 2, reason: 'O item não transmitido deve ser preservado.');

    flakySyncManager.dispose();
  });

  test('Simulação de Expiração de 24 Horas: Registros antigos devem ser descartados pelo TTL', () async {
    // Insere um registro recente (agora)
    await db.enqueueTelemetry(jsonEncode({'tipo': 'recente', 'velocidade': 50}));

    // Insere manualmente um registro simulando 26 horas atrás
    final vinteESeisHorasAtras = DateTime.now().toUtc().subtract(const Duration(hours: 26));
    await db.into(db.telemetryQueue).insert(
      TelemetryQueueCompanion.insert(
        payload: jsonEncode({'tipo': 'expirado_26h', 'velocidade': 30}),
        createdAt: Value(vinteESeisHorasAtras),
      ),
    );

    // Valida que inicialmente há 2 registros no banco
    final antesDoPrune = await db.peekTelemetryBatch(limit: 10);
    expect(antesDoPrune.length, 2);

    // Executa a rotina de limpeza de retenção de 24 horas
    await db.pruneOldTelemetry();

    // Valida que apenas o registro recente sobreviveu
    final aposPrune = await db.peekTelemetryBatch(limit: 10);
    expect(aposPrune.length, 1);
    expect(aposPrune.first.payload, contains('recente'));
  });
}

/// Cliente que simula falha após N requisições bem sucedidas
class FakeFlakyClient extends http.BaseClient {
  final int failAfterRequests;
  int _count = 0;

  FakeFlakyClient({required this.failAfterRequests});

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    _count++;
    if (_count > failAfterRequests) {
      throw http.ClientException('Queda súbita de rede no meio do lote');
    }

    final bytes = utf8.encode('true');
    return http.StreamedResponse(
      Stream.value(bytes),
      200,
      contentLength: bytes.length,
      headers: {'content-type': 'application/json'},
    );
  }
}

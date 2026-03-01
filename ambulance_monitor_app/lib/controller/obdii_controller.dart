import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:ambulance_monitor_app/service/bluetooth_service.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';

class OBDIIController {
  static final OBDIIController instance = OBDIIController._internal();
  OBDIIController._internal();

  final BluetoothService _bluetoothService = BluetoothService.instance;

  StreamSubscription<Uint8List>? _subscription;
  final StringBuffer _buffer = StringBuffer();
  Completer<String>? _completer;
  Stream<Uint8List>? _broadcastStream; // Novo: BroadcastStream para reutilização

  Future<BluetoothConnection?> get _connection async {
    return _bluetoothService.connection;
  }

  /// Envia um comando e aguarda a resposta crua até encontrar o caractere '>'
  Future<String> sendRaw(String command) async {
    final connection = await _connection;
    if (connection == null || !connection.isConnected) {
      throw StateError('Sem conexão Bluetooth');
    }

    // Cancela listener antigo e limpa o buffer
    await _subscription?.cancel();
    _buffer.clear();
    _completer = Completer<String>();

    // Converte o Stream de entrada em um BroadcastStream (se ainda não foi feito)
    _broadcastStream ??= connection.input!.asBroadcastStream();

    _subscription = _broadcastStream!.listen((Uint8List data) {
      final chunk = utf8.decode(data);
      _buffer.write(chunk);
      if (_buffer.toString().contains('>') && !_completer!.isCompleted) {
        final resposta = _buffer.toString().split('>')[0].trim();
        _completer!.complete(resposta);
      }
    });

    connection.output.add(utf8.encode('$command\r'));
    await connection.output.allSent;

    return _completer!.future.timeout(
      const Duration(seconds: 3),
      onTimeout: () {
        _subscription?.cancel();
        throw TimeoutException('Tempo excedido para comando: $command');
      },
    );
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    _buffer.clear();
    _completer = null;
    _broadcastStream = null; // Limpa o BroadcastStream ao dispor
  }

  // Comandos específicos (mantidos iguais)
  Future<String> getRPM() => sendRaw('010C');
  Future<String> getVelocidade() => sendRaw('010D');
  Future<String> getNivelCombustivel() => sendRaw('012F');
  Future<String> getFluxoArEntrada() => sendRaw('0110');
  Future<String> getTemperaturaLiqArrefecimento() => sendRaw('0105');
  Future<String> getTemperaturaOleo() => sendRaw('015C');
  Future<String> getPressaoColetorAdmissao() => sendRaw('010B');
  Future<String> getTensaoBateria() => sendRaw('0142');
  Future<String> getPressaoCombustivel() => sendRaw('010A');
  Future<String> getPosicaoAcelerador() => sendRaw('0111');
  Future<String> getNumeroIdentificacaoVIN() => sendRaw('0902');
  Future<String> getIndicadorTestes() => sendRaw('0101');
  Future<String> getNivelEmissao() => sendRaw('0104');
  Future<String> getFalhas() => sendRaw('0103');
}
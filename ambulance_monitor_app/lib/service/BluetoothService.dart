import 'package:flutter/foundation.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothService {
  // 👇 Singleton - instancia única
  static final BluetoothService _instance = BluetoothService._internal();
  factory BluetoothService() => _instance;
  BluetoothService._internal();

  final FlutterBluetoothSerial _bluetooth = FlutterBluetoothSerial.instance;
  BluetoothConnection? _connection;
  String address="";

  /// Getter da instância singleton
  static BluetoothService get instance => _instance;

  //Getter do ultimo endereço bluetooth salvo
  String getBluetoothAdress() => address;
  String setBluetoothAdress(address) => this.address = address;


  Future<bool> checkPermissions() async {
    final permissions = [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ];

    final statuses = await permissions.request();
    bool allGranted = statuses.values.every((status) => status.isGranted);

    if (allGranted) return true;

    bool permanentlyDenied = statuses.values.any((s) => s.isPermanentlyDenied);
    if (permanentlyDenied) {
      throw Exception("❗Permissões permanentemente negadas. Solicite manualmente.");
    }

    return false;
  }

  Future<void> ensureBluetoothOn() async {
    try {
      BluetoothState state = await _bluetooth.state;
      if (state == BluetoothState.STATE_OFF) {
        await _bluetooth.requestEnable();
      }
    } catch (e) {
       throw Exception('⚠️ Erro ao verificar estado do Bluetooth: $e');
    }
  }

  Future<List<BluetoothDevice>> getBondedDevices() async {
    try {
      return await _bluetooth.getBondedDevices();
    } catch (e) {
      throw Exception('⚠️ Erro ao buscar dispositivos pareados: $e');
    }
  }

  Stream<BluetoothDiscoveryResult> startDiscovery() {
    return _bluetooth.startDiscovery();
  }

  Future<BluetoothConnection?> connectToDevice(String address) async {
    try {
      if (_connection != null && _connection!.isConnected) {
        await disconnect();
        await Future.delayed(
          Duration(milliseconds: 300),
        ); // pequeno delay de segurança
      }
      _connection = await BluetoothConnection.toAddress(address);
      debugPrint('✅ Conectado a $address');
      setBluetoothAdress(address);
      return _connection;
    } catch (e) {
      debugPrint('❌ Falha na conexão com $address: $e');
      throw Exception('❌ Falha na conexão com $address: $e');
    }
  }

  Future<void> disconnect() async {
    try {
        await _connection!.close();
        await _connection!.finish(); // Aguarda o encerramento completo
        debugPrint('🔌 Dispositivo desconectado.');
    } catch (e) {
      throw Exception('⚠️ Erro ao desconectar: $e');
    } finally {
      _connection = null;
    }
  }

  BluetoothConnection? get connection => _connection;
  bool get isConnected => _connection != null && _connection!.isConnected;
}

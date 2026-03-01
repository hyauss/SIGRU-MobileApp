
import 'package:ambulance_monitor_app/service/bluetooth_service.dart';
import 'package:ambulance_monitor_app/service/parse_obdii_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';

class BluetoothPage extends StatefulWidget {
  const BluetoothPage({super.key});

  @override
  State<BluetoothPage> createState() => _BluetoothPageState();
}

class _BluetoothPageState extends State<BluetoothPage> {
  final BluetoothService _bluetoothService = BluetoothService();

  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _selectedDevice;
  String _status = 'Aguardando conexão...';
  Map<String, dynamic>? _obdData;

  @override
  void initState() {
    super.initState();
    _initializeBluetooth();
  }

  Future<void> _initializeBluetooth() async {
    bool permissionGranted = await _bluetoothService.checkPermissions();
    if (!permissionGranted) {
      setState(() {
        _status = 'Permissões não concedidas.';
      });
      return;
    }

    await _bluetoothService.ensureBluetoothOn();

    List<BluetoothDevice> devices = await _bluetoothService.getBondedDevices();
    setState(() {
      _devices = devices;
    });
  }

  Future<void> _discoverDevices() async {
    setState(() {
      _status = 'Buscando dispositivos...';
    });

    final results =
        await FlutterBluetoothSerial.instance.startDiscovery().toList();

    final newDevices =
        results
            .map((r) => r.device)
            .where(
              (device) => !_devices.any((d) => d.address == device.address),
            )
            .toList();

    setState(() {
      _devices.addAll(newDevices);
      _status = 'Busca concluída. Selecione um dispositivo.';
    });
  }

  Future<void> _connectAndFetchData() async {
    if (_selectedDevice == null) {
      setState(() {
        _status = 'Selecione um dispositivo para poder se conectar.';
      });
      return;
    }

    setState(() {
      _status = 'Conectando a ${_selectedDevice!.name}...';
      _obdData = {}; // limpa dados anteriores
    });

    try {
      // Conecta ao dispositivo
      await _bluetoothService.connectToDevice(_selectedDevice!.address);
      _obdData = await parseOBDII();
      setState(() {
        _status = 'Conectado! Coletando dados...';
      });
      setState(() {
        _status = 'Dados coletados com sucesso!';
        _obdData;
      });
    } catch (e) {
      setState(() {
        _status = 'Erro ao conectar ou coletar: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monitor Bluetooth')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              DropdownButton<BluetoothDevice>(
                value: _selectedDevice,
                hint: const Text('Selecione um dispositivo'),
                items:
                    _devices
                        .map(
                          (device) => DropdownMenuItem(
                            value: device,
                            child: Text(device.name ?? device.address),
                          ),
                        )
                        .toList(),
                onChanged: (device) {
                  setState(() {
                    _selectedDevice = device;
                  });
                },
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: _connectAndFetchData,
                    child: const Text('Conectar e Ler Dados'),
                  ),
                
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _discoverDevices,
                    child: const Text('Buscar novos dispositivos'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      FlutterBluetoothSerial.instance.openSettings();
                    },
                    child: const Text('Abrir configurações de Bluetooth'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
              Text(_status),
              const SizedBox(height: 16),
              if (_obdData != null)
                Expanded(
                  child: ListView(
                    children:
                        _obdData!.entries.map((entry) {
                          return ListTile(
                            title: Text(entry.key),
                            subtitle: Text('${entry.value}'),
                          );
                        }).toList(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

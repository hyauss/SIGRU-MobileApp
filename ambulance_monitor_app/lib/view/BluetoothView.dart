import 'package:ambulance_monitor_app/service/BluetoothService.dart';
import 'package:ambulance_monitor_app/service/ParseOBDII.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';

class BluetoothView extends StatefulWidget {
  const BluetoothView({super.key});

  @override
  State<BluetoothView> createState() => _BluetoothViewState();
}

class _BluetoothViewState extends State<BluetoothView> {
  final BluetoothService _bluetoothService = BluetoothService();
  final ExpansionTileController _expansionController =
      ExpansionTileController();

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
      appBar: AppBar(
        title: const Text('Configurações Bluetooth'),
        backgroundColor: const Color(0xFFE2E1E1),
      ),
      backgroundColor: const Color(0xFFE2E1E1),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ExpansionTile(
                controller: _expansionController,

                title: Text(
                  _selectedDevice?.name ??
                      _selectedDevice?.address ??
                      'Selecione um dispositivo',
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(),
                ),

                collapsedShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(),
                ),

                children: [
                  SizedBox(
                    height: 400,
                    child: ListView.builder(
                      itemCount: _devices.length,
                      itemBuilder: (context, index) {
                        final device = _devices[index];

                        return Column(
                          children: [
                            RadioListTile<BluetoothDevice>(
                              value: device,
                              groupValue: _selectedDevice,
                              title: Text(
                                device.name ?? 'Dispositivo desconhecido',
                              ),
                              subtitle: Text(device.address),
                              secondary: const Icon(Icons.bluetooth),

                              onChanged: (BluetoothDevice? value) {
                                setState(() {
                                  _selectedDevice = value;
                                });

                                _expansionController.collapse();
                              },
                            ),

                            // if (index < _devices.length - 1)
                            //   const Padding(
                            //     padding: EdgeInsets.symmetric(horizontal: 16),
                            //     child: Divider(height: 1),
                            //   ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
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
              
              Expanded(child: SingleChildScrollView(child: Text(_status))),

              // const SizedBox(height: 16),
              // if (_obdData != null)
              //   Expanded(
              //     child: ListView(
              //       children:
              //           _obdData!.entries.map((entry) {
              //             return ListTile(
              //               title: Text(entry.key),
              //               subtitle: Text('${entry.value}'),
              //             );
              //           }).toList(),
              //     ),
              //   ),
            ],
          ),
        ),
      ),
    );
  }
}

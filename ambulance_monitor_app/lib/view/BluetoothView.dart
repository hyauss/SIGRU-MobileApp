
import 'package:ambulance_monitor_app/core/designSystem/components/AppDrawer.dart';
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
  final ExpansibleController _expansionController =
      ExpansibleController();

  final ScrollController _scrollController = ScrollController();

  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _selectedDevice;
  String _status = 'Aguardando conexão...';
  Map<String, dynamic>? _obdData;

  @override
  void initState() {
    super.initState();
    _initializeBluetooth();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
      drawer: const AppDrawer(),
      backgroundColor: const Color(0xFFE2E1E1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E1E1),
        title: const Text(''),
        actions: [
          const Padding(
            padding: EdgeInsets.only(top: 10, right: 20),
            child: Text(
              'SIGRU',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Configurações Bluetooth',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: ScrollbarTheme(
                  data: ScrollbarThemeData(
                    thumbColor: WidgetStateProperty.all(
                      const Color(0xFF00BCD4),
                    ),
                    trackColor: WidgetStateProperty.all(
                      const Color(0xFFE2E1E1),
                    ),
                    trackBorderColor: WidgetStateProperty.all(
                      Colors.transparent,
                    ),
                  ),

                  child: Scrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                    trackVisibility: true,
                    thickness: 6,
                    radius: const Radius.circular(12),

                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.only(
                        right: 16,
                        bottom: 8,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Dispositivo Bluetooth',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 12),

                          ExpansionTile(
                            controller: _expansionController,

                            title: Text(
                              _selectedDevice?.name ??
                                  _selectedDevice?.address ??
                                  'Selecione um dispositivo',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),

                            leading: const Icon(
                              Icons.bluetooth,
                              color: Color(0xFF29439A),
                            ),

                            iconColor: const Color(0xFF29439A),
                            collapsedIconColor: const Color(0xFF29439A),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(
                                color: Color(0xFFBDBDBD),
                              ),
                            ),

                            collapsedShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(
                                color: Color(0xFFBDBDBD),
                              ),
                            ),

                            children: [
                              SizedBox(
                                height: 300,
                                child: RadioGroup<BluetoothDevice>(
                                  groupValue: _selectedDevice,
                                  onChanged: (BluetoothDevice? value) {
                                    setState(() {
                                      _selectedDevice = value;
                                    });

                                    _expansionController.collapse();
                                  },
                                  child: ListView.builder(
                                    itemCount: _devices.length,
                                    itemBuilder: (context, index) {
                                      final device = _devices[index];

                                      return Column(
                                        children: [
                                          RadioListTile<BluetoothDevice>(
                                            value: device,
                                            activeColor:
                                                const Color(0xFF29439A),

                                            title: Text(
                                              device.name ??
                                                  'Dispositivo desconhecido',
                                              style: const TextStyle(
                                                fontSize: 14,
                                              ),
                                            ),

                                            subtitle: Text(
                                              device.address,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),

                                            secondary: const Icon(
                                              Icons.bluetooth,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF29439A),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(
                                double.infinity,
                                45,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: _connectAndFetchData,
                            child: const Text(
                              'Conectar e Ler Dados',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF29439A),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(
                                double.infinity,
                                45,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: _discoverDevices,
                            child: const Text(
                              'Buscar novos dispositivos',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6B6E7A),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(
                                double.infinity,
                                45,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              FlutterBluetoothSerial.instance.openSettings();
                            },
                            child: const Text(
                              'Abrir configurações de Bluetooth',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            'Status da conexão',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _status,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

class CRUService {
  WebSocketChannel? _channel;

  Future<Stream<OccurrenceModel>> connect(String ambulanceId) async {
    final token = await SecureStorage.getToken();
    _channel = WebSocketChannel.connect(
      Uri.parse(
        '${ApiConfig.wsUrl}/ws/ambulance/$ambulanceId?token=$token',
      ),
    );

    return _channel!.stream.map((message) {
      final json = jsonDecode(message);

      return OccurrenceModel.fromJson(json);
    });
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }

    //TODO: Tem protocolo quando eu dou report numa inability?
    Future<void> reportInability(String motive) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'inability': motive}),
      );
      if (response.statusCode == 200) {
        return;
      }else{
        throw Exception(
        'Erro ao atualizar reportInability: ${response.statusCode}',
      );
      }
    } catch (e) {
      throw Exception('Erro ao realizar atualização de reportInability: $e');
    }
  }

  Future<void> updatePatients(List<PatientModel> patients) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'victims': patients.map((p) => p.toJson()).toList(),
        }),
      );

      if (response.statusCode == 200) {
        return;
      } else {
        throw Exception(
          'Erro ao atualizar pacientes da ocorrência: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao atualizar pacientes da ocorrência: $e');
    }
  }
}
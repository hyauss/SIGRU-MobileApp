import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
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
}
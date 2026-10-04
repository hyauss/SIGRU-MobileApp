import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:http/http.dart' as http;

class AmbulanceService {
  Ambulancemodel ambulancemodel = Ambulancemodel(
    isAvalible: AmbulanceStatus.available,
  );

  AmbulanceStatus getAvailability() {
    //TODO: service
    return ambulancemodel.isAvalible;
  }

  Future<void> setAvailability(AmbulanceStatus availability) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/ambulance/patch');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'status': availability.name}),
      );

      if (response.statusCode == 200) {
        ambulancemodel.isAvalible = availability;
        return;
      }

      throw Exception(
        'Erro ao atualizar disponibilidade: ${response.statusCode}',
      );
    } catch (e) {
      throw Exception('Erro ao realizar atualização de disponibilidade: $e');
    }
  }
}

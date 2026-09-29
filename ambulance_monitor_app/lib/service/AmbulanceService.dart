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
    return ambulancemodel.isAvalible;
  }

  Future<void> setAvailability(AmbulanceStatus availability) async {
    ambulancemodel.isAvalible = availability;

    final url = Uri.parse('${ApiConfig.baseUrl}/ambulance/update');

    final token = await SecureStorage.getToken();

    try {
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'availability': availability.name}),
      );

      if (response.statusCode == 200) {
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

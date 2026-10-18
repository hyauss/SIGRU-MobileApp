import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:http/http.dart' as http;

class AmbulanceService {
  final TokenService tokenService;

  Ambulancemodel ambulancemodel = Ambulancemodel(
    isAvalible: AmbulanceStatus.available,
  );

  AmbulanceService({TokenService? tokenService})
      : tokenService = tokenService ?? TokenService();

  Future<AmbulanceStatus> getAvailability() async {
    final token = await SecureStorage.getToken();
    if (token == null) {
      throw Exception('Token não encontrado no SecureStorage.');
    }

    final placa = tokenService.ambulancePlatefromToken(token);
    final url = Uri.parse('${ApiConfig.baseUrl}/ambulance/byPlaca/$placa');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final statusString = data['status'] ?? data['ambulanceStatus'];
        if (statusString == null) {
          throw Exception('Campo status não encontrado na resposta.');
        }

        final status = AmbulanceStatus.values.byName(statusString);
        ambulancemodel.isAvalible = status;
        return status;
      }

      throw Exception(
        'Erro ao buscar disponibilidade: ${response.statusCode}',
      );
    } catch (e) {
      throw Exception('Erro ao realizar busca de disponibilidade: $e');
    }
  }

  Future<void> setAvailability(AmbulanceStatus availability, [String? occurrenceId]) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/ambulance/patch');

    final token = await SecureStorage.getToken();

    try {
      final Map<String, dynamic> body = {'status': availability.name};
      if (availability == AmbulanceStatus.available || occurrenceId != null) {
        body['occurrenceId'] = occurrenceId ?? '';
      }

      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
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

  Future<void> finalizarPassagemCaso() async {
    final token = await SecureStorage.getToken();

    final response = await http.patch(
      Uri.parse('${ApiConfig.baseUrl}/occurrence/passagem-caso'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty)
            'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Erro ao registrar passagem do caso: ${response.statusCode} - ${response.body}',
      );
    }
  }
}

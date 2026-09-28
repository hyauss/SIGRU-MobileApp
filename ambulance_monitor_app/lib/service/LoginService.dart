import 'dart:convert';

import 'package:ambulance_monitor_app/core/ApiConfig.dart';
import 'package:ambulance_monitor_app/model/LoginResponseModel.dart';
import 'package:http/http.dart' as http;

class LoginService {
  Future<LoginResponseModel> login(
    String cpf,
    String senha,
    String placa,
  ) async {
    // Codifique a string para evitar problemas com caracteres especiais na URL

    // Construa a URL com os parâmetros
    final url = Uri.parse('${ApiConfig.baseUrl}/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json', // Cabeçalho opcional
        },
        body: jsonEncode({'senha': senha, 'CPF': cpf, 'placa': placa}),
      );

      // Verifique a resposta do servidor
      if (response.statusCode == 200) {
        return LoginResponseModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Erro ao realizar login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro ao realizar login: $e');
    }
  }
}

import 'package:ambulance_monitor_app/globals.dart';
import 'package:http/http.dart' as http;

Future<bool> verificao(String placa,String RG) async {
  // Codifique a string para evitar problemas com caracteres especiais na URL
  final placa_ = Uri.encodeComponent(placa);
  final RG_ = Uri.encodeComponent(RG);


  // Construa a URL com os parâmetros
  final url = Uri.parse('http://$ip:8080/ambulanceTracking/verificacao/$placa_/$RG_');

  try {
    // Faça a requisição GET
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json', // Cabeçalho opcional
      },
    );

    // Verifique a resposta do servidor
    if (response.body == "true") {
      print('String enviada com sucesso! Resposta: ${response.body}');
      return true;
    } else {
      print('Erro ao enviar string: ${response.statusCode}');
      print('Resposta: ${response.body}');
      return false;
    }
  } catch (e) {
    print('Erro na requisição: $e');
    return false;
  }
}

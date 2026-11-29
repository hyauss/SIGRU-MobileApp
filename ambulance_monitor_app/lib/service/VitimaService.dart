import 'dart:convert';
import 'package:ambulance_monitor_app/globals.dart';
import 'package:ambulance_monitor_app/globals.dart' as globals;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;



Future vitimaService(
  String nome,
  String? rgVitima,
  int idade,
  String sexo,
  String tipoSanguineo,
  int alarmeFrequenciaCardiaca,
  int alarmePressaoArterial,
  int alarmeFrequenciaRespiratoria,
  int alarmeSaturacaoOxigenio,
) async {
  final dados = {
    "nome": nome,
    "idade": idade,
    "sexo": sexo,
    "tipoSanguineo": tipoSanguineo,
    "alarmeFrequenciaCardiaca": alarmeFrequenciaCardiaca,
    "alarmePressaoArterial": alarmePressaoArterial,
    "alarmeFrequenciaRespiratoria": alarmeFrequenciaRespiratoria,
    "alarmeSaturacaoOxigenio": alarmeSaturacaoOxigenio,
    "estado": 0,
    "rg": rgVitima,
  };

  final url = Uri.parse("http://$ip:8080/victim");

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(dados),
      );
    debugPrint(response.body);
    return globals.idVitima = response.body;
  } catch (e) {
    debugPrint('Erro na requisição: $e');
  }
}

Future vitimaServiceUpdate(
  String id,
  String nome,
  String? rgVitima,
  int idade,
  String sexo,
  String tipoSanguineo,
  int alarmeFrequenciaCardiaca,
  int alarmePressaoArterial,
  int alarmeFrequenciaRespiratoria,
  int alarmeSaturacaoOxigenio,
) async {
  final dados = {
    "id" : id,
    "nome": nome,
    "idade": idade,
    "sexo": sexo,
    "tipoSanguineo": tipoSanguineo,
    "alarmeFrequenciaCardiaca": alarmeFrequenciaCardiaca,
    "alarmePressaoArterial": alarmePressaoArterial,
    "alarmeFrequenciaRespiratoria": alarmeFrequenciaRespiratoria,
    "alarmeSaturacaoOxigenio": alarmeSaturacaoOxigenio,
    "estado": 0,
    "rg": rgVitima,
  };

  final url = Uri.parse("http://$ip:8080/victim");

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(dados),
      );
    debugPrint(response.body);
    return globals.idVitima = response.body;
  } catch (e) {
    debugPrint('Erro na requisição: $e');
  }
}
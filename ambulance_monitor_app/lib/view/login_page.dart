//Passar nome do Socorrista (resposavel) e placa da ambulancia

import 'package:ambulance_monitor_app/service/verificacao_service.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String RG = "";
  String placa = "";

  Widget _body() {
    return SingleChildScrollView(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  width: 80,
                  height: 80,
                  child: Image.asset('assets/imagens/point_icon.png')),
              SizedBox(
                width: 20,
                height: 20,
              ),
              TextField(
                onChanged: (text) {
                  RG = text;
                },
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    labelText: "RG:", border: OutlineInputBorder()),
              ),
              SizedBox(height: 10),
              TextField(
                onChanged: (text) {
                  placa = text;
                },
                decoration: InputDecoration(
                    labelText: "Placa:", border: OutlineInputBorder()),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () async {
                  bool verificao_ = await verificao(placa, RG);
                  if (verificao_ != false) {
                    Navigator.of(context).pushNamed(
                      '/home',
                      arguments: {'rg': RG, 'placa': placa}
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text(
                            "Placa ou RG não encontrados!",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop(); // Fecha o popup
                              },
                              child: Text("Ok"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
                child: Text("Entrar"),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset(
              "assets/imagens/maca_background.jpeg",
              fit: BoxFit.cover,
            )),
        Container(
          color: Colors.black.withValues(alpha: 0.2),
        ),
        _body(),
      ],
    ));
  }
}

//verificar placa, feito isso mandar um ambulacne.json com as informações dai pra frente.
//ir para uma pagina que mostre informações da ambulancia e diga que o cliente está conectado.

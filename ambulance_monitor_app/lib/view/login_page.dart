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
  String senha = "";

  Widget _body() {
    return SingleChildScrollView(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: Image.asset('assets/imagens/samu-seeklogo.png'),
              ),
              SizedBox(width: 20, height: 20),
              Text(
                'CPF',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 7),
              TextField(
                onChanged: (text) {
                  RG = text;
                },
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  labelText: "",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Placa da ambulância',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 7),
              TextField(
                onChanged: (text) {
                  placa = text;
                },
                decoration: InputDecoration(
                  labelText: "",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Senha',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 7),
              TextField(
                onChanged: (text) {
                  senha = text;
                },
                decoration: InputDecoration(
                  labelText: "",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  bool verificao_ = await verificao(placa, RG);
                  if (verificao_ != false) {
                    Navigator.of(
                      context,
                    ).pushNamed('/home', arguments: {'rg': RG, 'placa': placa});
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(children: [_body()]));
  }
}

//verificar placa, feito isso mandar um ambulacne.json com as informações dai pra frente.
//ir para uma pagina que mostre informações da ambulancia e diga que o cliente está conectado.

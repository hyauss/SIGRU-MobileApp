//Passar nome do Socorrista (resposavel) e placa da ambulancia

import 'package:ambulance_monitor_app/viewModel/AuthViewModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final formKey = GlobalKey<FormState>();
  String cpf = "";
  String placa = "";
  String senha = "";
  bool senhaOculta = true;

  Widget _body() {

    final authVM = context.watch<AuthViewModel>();
    final cruVM = context.watch<CRUViewModel>();
    return SingleChildScrollView(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/imagens/ambulance.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'SIGRU',
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                Padding(padding: const EdgeInsets.only(bottom: 53)),
                Text("Faça o login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),),
                Padding(padding: const EdgeInsets.only(bottom: 41)),
                Text(
                  'CPF',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 7),
                TextField(
                  onChanged: (text) {
                    cpf = text;
                  },
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(11),
                  ],
                  decoration: InputDecoration(
                    labelText: "",
                    hintText: '_ _ _ . _ _ _ . _ _ _ - _ _',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                Padding(padding: const EdgeInsets.only(bottom: 23)),
                Text(
                  'Placa da ambulância',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 7),
                TextFormField(
                  textCapitalization: TextCapitalization.characters,
                  onChanged: (text) {
                    placa = text.toUpperCase();
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Informe a placa da ambulância.';
                    }

                    final placa = value.toUpperCase();

                    final placaAntiga = RegExp(r'^[A-Z]{3}-\d{4}$');
                    final placaMercosul = RegExp(r'^[A-Z]{3}\d[A-Z]\d{2}$');

                    if (!placaAntiga.hasMatch(placa) &&
                        !placaMercosul.hasMatch(placa)) {
                      return 'Formato de placa inválido. Ex: ABC-1234 ou ABC1D23.';
                    }

                    return null;
                  },
                  decoration: InputDecoration(border: OutlineInputBorder( borderRadius: BorderRadius.circular(8),)),
                ),
                Padding(padding: const EdgeInsets.only(bottom: 23)),
                Text(
                  'Senha',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 7),
                TextField(
                  obscureText: senhaOculta,
                  onChanged: (text) {
                    senha = text;
                  },
                  decoration: InputDecoration(
                    labelText: "",
                    border: OutlineInputBorder( borderRadius: BorderRadius.circular(8),),
                    suffixIcon: IconButton(icon: Icon(
                      senhaOculta
                      ? Icons.visibility_off
                      : Icons.visibility,
                    ), onPressed: (){
                      setState(() {
                        senhaOculta =! senhaOculta;
                      });
                    },)
                  ),
                ),
                Padding(padding: const EdgeInsets.only(bottom: 58)),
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
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    await authVM.login(cpf, senha, placa);
                    if (authVM.error == null) {
                      await cruVM.loadOccurrence(placa);

                      if (!mounted) return;

                      Navigator.of(context).pushReplacementNamed('/home');
                    } else {
                      if (!mounted) return;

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

import 'package:ambulance_monitor_app/globals.dart' as globals;
import 'package:ambulance_monitor_app/service/VitimaService.dart';
import 'package:flutter/material.dart';

//Todo botao para dizer que nao tem mais vitima que seta a variavel global pra null e finalizar o atendimento.

class CadastroVitimaView extends StatefulWidget {
  const CadastroVitimaView({super.key});

  @override
  State<CadastroVitimaView> createState() => _CadastroVitimaViewState();
}

class _CadastroVitimaViewState extends State<CadastroVitimaView> {
  final _formKey = GlobalKey<FormState>();

  String? rg;
  String? nome;
  int? idade;
  String? sexo;
  String? tipoSanguineo;
  int? alarmeFrequenciaCardiaca;
  int? alarmePressaoArterial;
  int? alarmeFrequenciaRespiratoria;
  int? alarmeSaturacaoOxigenio;

  final tiposSanguineos = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
  final sexos = ['Masculino', 'Feminino'];
  final opcoesBinarias = [0, 1];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Vítima')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'RG (opcional)'),
                onSaved: (value) => rg = value?.isEmpty ?? true ? null : value,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nome'),
                onSaved: (value) => nome = value,
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Informe o nome'
                            : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Idade'),
                keyboardType: TextInputType.number,
                onSaved: (value) => idade = int.tryParse(value ?? ''),
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Informe a idade'
                            : null,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Sexo'),
                items:
                    sexos
                        .map(
                          (sexo) =>
                              DropdownMenuItem(value: sexo, child: Text(sexo)),
                        )
                        .toList(),
                onChanged: (value) => sexo = value,
                validator: (value) => value == null ? 'Selecione o sexo' : null,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Tipo Sanguíneo'),
                items:
                    tiposSanguineos
                        .map(
                          (tipo) =>
                              DropdownMenuItem(value: tipo, child: Text(tipo)),
                        )
                        .toList(),
                onChanged: (value) => tipoSanguineo = value,
                validator:
                    (value) =>
                        value == null ? 'Selecione o tipo sanguíneo' : null,
              ),
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(labelText: 'Alarme FC (0/1)'),
                items:
                    opcoesBinarias
                        .map(
                          (op) => DropdownMenuItem(
                            value: op,
                            child: Text(op.toString()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => alarmeFrequenciaCardiaca = value,
                validator:
                    (value) => value == null ? 'Selecione alarme FC' : null,
              ),
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(labelText: 'Alarme PA (0/1)'),
                items:
                    opcoesBinarias
                        .map(
                          (op) => DropdownMenuItem(
                            value: op,
                            child: Text(op.toString()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => alarmePressaoArterial = value,
                validator:
                    (value) => value == null ? 'Selecione alarme PA' : null,
              ),
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(labelText: 'Alarme FR (0/1)'),
                items:
                    opcoesBinarias
                        .map(
                          (op) => DropdownMenuItem(
                            value: op,
                            child: Text(op.toString()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => alarmeFrequenciaRespiratoria = value,
                validator:
                    (value) => value == null ? 'Selecione alarme FR' : null,
              ),
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(labelText: 'Alarme O2 (0/1)'),
                items:
                    opcoesBinarias
                        .map(
                          (op) => DropdownMenuItem(
                            value: op,
                            child: Text(op.toString()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => alarmeSaturacaoOxigenio = value,
                validator:
                    (value) => value == null ? 'Selecione alarme O2' : null,
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        _formKey.currentState?.save();
                        vitimaService(
                          nome!,
                          rg,
                          idade!,
                          sexo!,
                          tipoSanguineo!,
                          alarmeFrequenciaCardiaca!,
                          alarmePressaoArterial!,
                          alarmeFrequenciaRespiratoria!,
                          alarmeSaturacaoOxigenio!,
                        ).then((id) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Atendimento iniciado'),
                            ),
                          );
                        });
                      }
                    },
                    child: const Text('Iniciar Atendimento'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if ((_formKey.currentState?.validate() ?? false) &&
                          globals.idVitima != null) {
                        _formKey.currentState?.save();
                        vitimaServiceUpdate(
                          globals.idVitima!,
                          nome!,
                          rg,
                          idade!,
                          sexo!,
                          tipoSanguineo!,
                          alarmeFrequenciaCardiaca!,
                          alarmePressaoArterial!,
                          alarmeFrequenciaRespiratoria!,
                          alarmeSaturacaoOxigenio!,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Dados atualizados')),
                        );
                      }
                    },
                    child: const Text('Atualizar Dados'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        _formKey.currentState?.reset();
                        globals.idVitima = null;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Atendimento finalizado')),
                      );
                    },
                    child: const Text('Finalizar Atendimento'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

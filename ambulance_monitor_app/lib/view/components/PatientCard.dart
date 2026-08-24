import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Patientcard extends StatelessWidget {
  final int index;
  final PatientModel patient;

  const Patientcard({super.key, required this.index, required this.patient});

  @override
  Widget build(BuildContext context) {
    final CRUVM = context.read<CRUViewModel>();
    return ExpansionTile(
      title: Text("Paciente ${index + 1}"),
      children: [
         const _SectionTitle(
            title: "Identificação do Paciente",
          ),

          _textField("Nome"),
          _textField("Idade"),
          _textField("Data de nascimento"),

          _dropdown(
            label: "Tipo Sanguíneo",
            items: const [
              "A+",
              "A-",
              "B+",
              "B-",
              "AB+",
              "AB-",
              "O+",
              "O-",
            ],
          ),

          _dropdown(
            label: "Sexo biológico",
            items: const [
              "Masculino",
              "Feminino",
              "Outro",
            ],
          ),

          _dropdown(
            label: "Tipo do documento do paciente",
            items: const [
              "RG",
              "CPF",
              "Outro",
            ],
          ),

          _textField("Número do documento do paciente"),

          _dropdown(
            label: "Etnia do paciente",
            items: const [
              "Branca",
              "Preta",
              "Parda",
              "Amarela",
              "Indígena",
            ],
          ),

          const _SectionTitle(
            title: "Contexto da Ocorrência",
          ),

          _textField(
            "Queixa principal",
            maxLines: 3,
          ),

          _textField(
            "Ambiente do evento",
            maxLines: 3,
          ),

          _textField(
            "Local onde paciente foi encontrado",
            maxLines: 3,
          ),

          _textField(
            "Vestes do paciente",
            maxLines: 3,
          ),

          const _SectionTitle(
            title: "Classificação e Gravidade Inicial",
          ),

          _dropdown(
            label: "Classificação de Risco",
            items: const [
              "Vermelho",
              "Laranja",
              "Amarelo",
              "Verde",
              "Azul",
            ],
          ),

          const SizedBox(height: 8),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Está com hemorragia?",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Row(
            children: [
              Radio(
                value: true,
                groupValue: null,
                onChanged: (_) {},
              ),
              const Text(
                "Sim",
                style: TextStyle(fontSize: 10),
              ),
              Radio(
                value: false,
                groupValue: null,
                onChanged: (_) {},
              ),
              const Text(
                "Não",
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),

          const _SectionTitle(
            title: "Avaliação Neurológica (Glasgow)",
          ),

          _dropdown(
            label: "Abertura ocular (O)",
            items: const [
              "4",
              "3",
              "2",
              "1",
            ],
          ),

          _dropdown(
            label: "Resposta verbal (V)",
            items: const [
              "5",
              "4",
              "3",
              "2",
              "1",
            ],
          ),

          _dropdown(
            label: "Resposta motora (M)",
            items: const [
              "6",
              "5",
              "4",
              "3",
              "2",
              "1",
            ],
          ),

          _dropdown(
            label: "Reatividade pupilar (P)",
            items: const [
              "Normal",
              "Alterada",
            ],
          ),

          const _SectionTitle(
            title: "Sinais Vitais",
          ),

          _textField("Pressão arterial (mmHg)"),
          _textField("Pressão de pulso (mmHg)"),
          _textField("Frequência cardíaca (bpm)"),
          _textField("Frequência respiratória (rpm)"),
          _textField("Glicemia capilar (mg/dL)"),
          _textField("Oximetria de pulso (%)"),
          _textField("Temperatura (°C)"),

          const _SectionTitle(
            title: "Histórico Clínico",
          ),

          _textField("Doenças pré-existentes"),
          _textField("Medicamentos usados diariamente"),
          _textField("Alergias"),
          _textField("Realiza algum tratamento?"),
          _textField("Horário da última refeição"),

          const _SectionTitle(
            title: "Condições Específicas",
          ),

          _dropdown(
            label: "Está grávida?",
            items: const [
              "Sim",
              "Não",
              "Não informado",
            ],
          ),

          const _SectionTitle(
            title: "Observações Gerais",
          ),

          _textField(
            "Outras informações",
            maxLines: 4,
          ),

        GestureDetector(
          onLongPress: () {
            CRUVM.removePatient(patient);
          },
          child: TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.delete_outline),
            label: const Text("Excluir paciente"),
          ),
        ),
      ],
    );
  }

  static Widget _textField(
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            maxLines: maxLines,
            style: const TextStyle(
              fontSize: 11,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dropdown({
    required String label,
    required List<String> items,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

          DropdownButtonFormField<String>(
            items: items
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 11,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: (_) {},

            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 4,
        bottom: 8,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}


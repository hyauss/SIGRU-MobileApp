import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/components/DropDownComponent.dart';
import 'package:ambulance_monitor_app/view/components/SectionTitleComponent.dart';
import 'package:ambulance_monitor_app/view/components/TextFieldComponent.dart';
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
         const SectionTitleComponent(
            title: "Identificação do Paciente",
          ),

          TextfFieldComponent(label: "Nome"),
          TextfFieldComponent(label: "Idade"),
          TextfFieldComponent(label: "Data de nascimento"),

          DropDownComponent(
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

          DropDownComponent(
            label: "Sexo biológico",
            items: const [
              "Masculino",
              "Feminino",
              "Outro",
            ],
          ),

          DropDownComponent(
            label: "Tipo do documento do paciente",
            items: const [
              "RG",
              "CPF",
              "Outro",
            ],
          ),

          TextfFieldComponent(label: "Número do documento do paciente"),

          DropDownComponent(
            label: "Etnia do paciente",
            items: const [
              "Branca",
              "Preta",
              "Parda",
              "Amarela",
              "Indígena",
            ],
          ),

          const SectionTitleComponent(
            title: "Contexto da Ocorrência",
          ),

          TextfFieldComponent(label: 
            "Queixa principal",
            maxLines: 3,
          ),

          TextfFieldComponent(label: 
            "Ambiente do evento",
            maxLines: 3,
          ),

          TextfFieldComponent(label: 
            "Local onde paciente foi encontrado",
            maxLines: 3,
          ),

          TextfFieldComponent(label: 
            "Vestes do paciente",
            maxLines: 3,
          ),

          const SectionTitleComponent(
            title: "Classificação e Gravidade Inicial",
          ),

          DropDownComponent(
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

          const SectionTitleComponent(
            title: "Avaliação Neurológica (Glasgow)",
          ),

          DropDownComponent(
            label: "Abertura ocular (O)",
            items: const [
              "4",
              "3",
              "2",
              "1",
            ],
          ),

          DropDownComponent(
            label: "Resposta verbal (V)",
            items: const [
              "5",
              "4",
              "3",
              "2",
              "1",
            ],
          ),

          DropDownComponent(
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

          DropDownComponent(
            label: "Reatividade pupilar (P)",
            items: const [
              "Normal",
              "Alterada",
            ],
          ),

          const SectionTitleComponent(
            title: "Sinais Vitais",
          ),

          TextfFieldComponent(label: "Pressão arterial (mmHg)"),
          TextfFieldComponent(label: "Pressão de pulso (mmHg)"),
          TextfFieldComponent(label: "Frequência cardíaca (bpm)"),
          TextfFieldComponent(label: "Frequência respiratória (rpm)"),
          TextfFieldComponent(label: "Glicemia capilar (mg/dL)"),
          TextfFieldComponent(label: "Oximetria de pulso (%)"),
          TextfFieldComponent(label: "Temperatura (°C)"),

          const SectionTitleComponent(
            title: "Histórico Clínico",
          ),

          TextfFieldComponent(label: "Doenças pré-existentes"),
          TextfFieldComponent(label: "Medicamentos usados diariamente"),
          TextfFieldComponent(label: "Alergias"),
          TextfFieldComponent(label: "Realiza algum tratamento?"),
          TextfFieldComponent(label: "Horário da última refeição"),

          const SectionTitleComponent(
            title: "Condições Específicas",
          ),

          DropDownComponent(
            label: "Está grávida?",
            items: const [
              "Sim",
              "Não",
              "Não informado",
            ],
          ),

          const SectionTitleComponent(
            title: "Observações Gerais",
          ),

          TextfFieldComponent(label: 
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
}

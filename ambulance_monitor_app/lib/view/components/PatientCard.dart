import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/components/DropDownComponent.dart';
import 'package:ambulance_monitor_app/view/components/SectionTitleComponent.dart';
import 'package:ambulance_monitor_app/view/components/TextFieldComponent.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class Patientcard extends StatefulWidget {
  final int index;
  final PatientModel patient;

  const Patientcard({
    super.key,
    required this.index,
    required this.patient,
  });

  @override
  State<Patientcard> createState() => _PatientcardState();
}

class _PatientcardState  extends State<Patientcard> {

  late final TextEditingController nameController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.patient.name ?? "",
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final patient = widget.patient;
    final index = widget.index;
    final CRUVM = context.read<CRUViewModel>();
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text("Paciente ${index + 1}"),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onLongPress: () {
              CRUVM.removePatient(patient);
            },
            child: TextButton.icon(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              onPressed: () {},
              icon: const Icon(Icons.delete_outline, color: Color(0xFF2D418C)),
              label: const Text(
                "Excluir paciente",
                style: TextStyle(color: Color(0xFF2D418C)),
              ),
            ),
          ),
        ),

        const SectionTitleComponent(title: "Identificação do Paciente"),

        TextfFieldComponent(label: "Nome",controller: nameController,onChanged: (value){patient.name = value;}),
        TextfFieldComponent(label: "Idade"),
        TextfFieldComponent(label: "Data de nascimento"),

        DropDownComponent<BloodType>(
          label: "Tipo Sanguíneo",
          items: BloodType.values,
          itemLabel: (type) => type.label,
          value: patient.bloodType,
          onChanged: (value){
            patient.bloodType = value;
          }
        ),

        DropDownComponent<BiologicalSex>(
          label: "Sexo biológico",
          items: BiologicalSex.values,
          itemLabel: (type) => type.label,
          value: patient.biologicalSex,
          onChanged: (value){
            patient.biologicalSex = value;
          }
          
        ),

        DropDownComponent<DocumentType>(
          label: "Tipo do documento do paciente",
          items: DocumentType.values,
          itemLabel: (type) => type.label,
          value: patient.documentType,
          onChanged: (value){
            patient.documentType = value;
          }
        ),

        TextfFieldComponent(label: "Número do documento do paciente"),

        DropDownComponent<Ethnicity>(
          label: "Etnia do paciente",
          items: Ethnicity.values,
          itemLabel: (type) => type.label,
          value: patient.ethnicity,
          onChanged: (value){
            patient.ethnicity = value;
          }
        ),

        const SectionTitleComponent(title: "Contexto da Ocorrência"),

        TextfFieldComponent(label: "Queixa principal", maxLines: 3),

        TextfFieldComponent(label: "Ambiente do evento", maxLines: 3),

        TextfFieldComponent(
          label: "Local onde paciente foi encontrado",
          maxLines: 3,
        ),

        TextfFieldComponent(label: "Vestes do paciente", maxLines: 3),

        const SectionTitleComponent(title: "Classificação e Gravidade Inicial"),

        DropDownComponent<RiscClassification>(
          label: "Classificação de Risco",
          items: RiscClassification.values,
          itemLabel: (type) => type.label,
          value: patient.riscClassification,
          onChanged: (value){
            patient.riscClassification = value;
          }
        ),

        const SizedBox(height: 8),

        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Está com hemorragia?",
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ),

        Row(
          children: [
            Radio(value: true, groupValue: null, onChanged: (_) {}),
            const Text("Sim", style: TextStyle(fontSize: 10)),
            Radio(value: false, groupValue: null, onChanged: (_) {}),
            const Text("Não", style: TextStyle(fontSize: 10)),
          ],
        ),

        const SectionTitleComponent(title: "Avaliação Neurológica (Glasgow)"),

        DropDownComponent<EyeOpening>(
          label: "Abertura ocular (O)",
          items: EyeOpening.values,
          itemLabel: (type) => type.label,
          value: patient.eyeOpening,
          onChanged: (value){
            patient.eyeOpening = value;
          }
        ),

        DropDownComponent<VerbalResponse>(
          label: "Resposta verbal (V)",
          items: VerbalResponse.values,
          itemLabel: (type) => type.label,
          value: patient.verbalResponse,
          onChanged: (value){
            patient.verbalResponse = value;
          }
        ),

        DropDownComponent<MotorResponse>(
          label: "Resposta motora (M)",
          items: MotorResponse.values,
          itemLabel: (type) => type.label,
          value: patient.motorResponse,
          onChanged: (value){
            patient.motorResponse = value;
          }
        ),

        DropDownComponent<PupillaryReactivity>(
          label: "Reatividade pupilar (P)",
          items: PupillaryReactivity.values,
          itemLabel: (type) => type.label,
          value: patient.pupillaryReactivity,
          onChanged: (value){
            patient.pupillaryReactivity = value;
          }
        ),

        const SectionTitleComponent(title: "Sinais Vitais"),

        TextfFieldComponent(label: "Pressão arterial (mmHg)"),
        TextfFieldComponent(label: "Pressão de pulso (mmHg)"),
        TextfFieldComponent(label: "Frequência cardíaca (bpm)"),
        TextfFieldComponent(label: "Frequência respiratória (rpm)"),
        TextfFieldComponent(label: "Glicemia capilar (mg/dL)"),
        TextfFieldComponent(label: "Oximetria de pulso (%)"),
        TextfFieldComponent(label: "Temperatura (°C)"),

        const SectionTitleComponent(title: "Histórico Clínico"),

        TextfFieldComponent(label: "Doenças pré-existentes"),
        TextfFieldComponent(label: "Medicamentos usados diariamente"),
        TextfFieldComponent(label: "Alergias"),
        TextfFieldComponent(label: "Realiza algum tratamento?"),
        TextfFieldComponent(label: "Horário da última refeição"),

        const SectionTitleComponent(title: "Condições Específicas"),

        DropDownComponent<Pregnant>(
          label: "Está grávida?",
          items: Pregnant.values,
          itemLabel: (type) => type.label,
          value: patient.pregnant,
          onChanged: (value){
            patient.pregnant = value;
          }
        ),

        const SectionTitleComponent(title: "Observações Gerais"),

        TextfFieldComponent(label: "Outras informações", maxLines: 4),
      ],
    );
  }
}

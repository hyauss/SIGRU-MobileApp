import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/view/DeletePacientConfirmationView.dart';
import 'package:ambulance_monitor_app/view/components/DatePickerComponent.dart';
import 'package:ambulance_monitor_app/view/components/DropDownComponent.dart';
import 'package:ambulance_monitor_app/view/components/SectionTitleComponent.dart';
import 'package:ambulance_monitor_app/view/components/TextFieldComponent.dart';
import 'package:ambulance_monitor_app/viewModel/CRUViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Patientcard extends StatefulWidget {
  final int index;
  final PatientModel patient;

  const Patientcard({super.key, required this.index, required this.patient});

  @override
  State<Patientcard> createState() => _PatientcardState();
}

class _PatientcardState extends State<Patientcard> {
  late final TextEditingController nameController;
  late final TextEditingController ageController;
  late final TextEditingController dateOfBirthController;
  late final TextEditingController documentNumberController;
  late final TextEditingController mainComplaintController;
  late final TextEditingController eventSituationController;
  late final TextEditingController pacientLocWhenFoundController;
  late final TextEditingController pacientClothesWhenFoundController;

  late final TextEditingController bloodPressureMmHgController;
  late final TextEditingController pulsePressureMmHgController;
  late final TextEditingController heartRateBpmController;
  late final TextEditingController respiratoryRateMrmController;
  late final TextEditingController capillaryBloodGlucoseMgDLController;
  late final TextEditingController pulseOximetryPercentController;
  late final TextEditingController temperatureCController;

  late final TextEditingController preExistingConditionsController;
  late final TextEditingController dailyMedicationsController;
  late final TextEditingController allergiesController;
  late final TextEditingController undergoingTreatmentController;
  late final TextEditingController lastMealTimeController;
  late final TextEditingController otherInformationController;

  @override
  void initState() {
    super.initState();

    final patient = widget.patient;

    nameController = TextEditingController(text: patient.name ?? "");

    ageController = TextEditingController(text: patient.age?.toString() ?? "");

    dateOfBirthController = TextEditingController(
      text:
          patient.dateOfBirth != null
              ? "${patient.dateOfBirth!.day.toString().padLeft(2, '0')}/"
                  "${patient.dateOfBirth!.month.toString().padLeft(2, '0')}/"
                  "${patient.dateOfBirth!.year}"
              : "",
    );

    documentNumberController = TextEditingController(
      text: patient.documentNumber ?? "",
    );

    mainComplaintController = TextEditingController(
      text: patient.mainComplaint ?? "",
    );

    eventSituationController = TextEditingController(
      text: patient.eventSituation ?? "",
    );

    pacientLocWhenFoundController = TextEditingController(
      text: patient.pacientLocWhenFound ?? "",
    );

    pacientClothesWhenFoundController = TextEditingController(
      text: patient.pacientClothesWhenFound ?? "",
    );

    bloodPressureMmHgController = TextEditingController(
      text: patient.bloodPressureMmHg?.toString() ?? "",
    );

    pulsePressureMmHgController = TextEditingController(
      text: patient.pulsePressureMmHg?.toString() ?? "",
    );

    heartRateBpmController = TextEditingController(
      text: patient.heartRateBpm?.toString() ?? "",
    );

    respiratoryRateMrmController = TextEditingController(
      text: patient.respiratoryRateMrm?.toString() ?? "",
    );

    capillaryBloodGlucoseMgDLController = TextEditingController(
      text: patient.capillaryBloodGlucoseMgDL?.toString() ?? "",
    );

    pulseOximetryPercentController = TextEditingController(
      text: patient.pulseOximetryPercent?.toString() ?? "",
    );

    temperatureCController = TextEditingController(
      text: patient.temperatureC?.toString() ?? "",
    );

    preExistingConditionsController = TextEditingController(
      text: patient.preExistingConditions ?? "",
    );

    dailyMedicationsController = TextEditingController(
      text: patient.dailyMedications ?? "",
    );

    allergiesController = TextEditingController(text: patient.allergies ?? "");

    undergoingTreatmentController = TextEditingController(
      text: patient.undergoingTreatment ?? "",
    );

    lastMealTimeController = TextEditingController(
      text: patient.lastMealTime ?? "",
    );

    otherInformationController = TextEditingController(
      text: patient.otherInformation ?? "",
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    dateOfBirthController.dispose();
    documentNumberController.dispose();
    mainComplaintController.dispose();
    eventSituationController.dispose();
    pacientLocWhenFoundController.dispose();
    pacientClothesWhenFoundController.dispose();
    bloodPressureMmHgController.dispose();
    pulsePressureMmHgController.dispose();
    heartRateBpmController.dispose();
    respiratoryRateMrmController.dispose();
    capillaryBloodGlucoseMgDLController.dispose();
    pulseOximetryPercentController.dispose();
    temperatureCController.dispose();
    preExistingConditionsController.dispose();
    dailyMedicationsController.dispose();
    allergiesController.dispose();
    undergoingTreatmentController.dispose();
    lastMealTimeController.dispose();
    otherInformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final patient = widget.patient;
    final index = widget.index;
    final cruVM = context.read<CRUViewModel>();
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(),
      ),

      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(),
      ),

      title: Text(
        patient.name?.isNotEmpty == true
            ? patient.name!
            : "Paciente ${index + 1}",
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),

      children: [
        const SizedBox(height: 24),

        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onLongPress: () {
              showModalBottomSheet(
                          context: context,
                          isScrollControlled: false,
                          backgroundColor: Colors.transparent,
                          builder: (context) {
                            return DeletePacientConfirmationView(patient: patient);
                          },
                        );
            },
            child: TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () {},
              icon: const Icon(Icons.delete_outline, color: Color(0xFF2D418C)),
              label: const Text(
                "Excluir paciente",
                style: TextStyle(
                  color: Color(0xFF2D418C),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),

        const SectionTitleComponent(title: "Identificação do Paciente"),

        TextfFieldComponent(
          label: "Nome",
          controller: nameController,
          onChanged: (value) {
            setState(() {
              patient.name = value;
            });
          },
        ),

        TextfFieldComponent(
          label: "Idade",
          controller: ageController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.age = int.tryParse(value ?? "");
          },
        ),

        DatePickerComponent(
          label: "Data de nascimento",
          hintText: "_ _ / _ _ / _ _ _ _",
          controller: dateOfBirthController,
          initialDate: patient.dateOfBirth,
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          onDateChanged: (date) {
            patient.dateOfBirth = date;
          },
        ),

        DropDownComponent<BloodType>(
          label: "Tipo Sanguíneo",
          items: BloodType.values,
          itemLabel: (type) => type.label,
          value: patient.bloodType,
          onChanged: (value) {
            patient.bloodType = value;
          },
        ),

        DropDownComponent<BiologicalSex>(
          label: "Sexo biológico",
          items: BiologicalSex.values,
          itemLabel: (type) => type.label,
          value: patient.biologicalSex,
          onChanged: (value) {
            patient.biologicalSex = value;
          },
        ),

        DropDownComponent<DocumentType>(
          label: "Tipo do documento do paciente",
          items: DocumentType.values,
          itemLabel: (type) => type.label,
          value: patient.documentType,
          onChanged: (value) {
            patient.documentType = value;
          },
        ),

        TextfFieldComponent(
          label: "Número do documento do paciente",
          controller: documentNumberController,
          onChanged: (value) {
            patient.documentNumber = value;
          },
        ),

        DropDownComponent<Ethnicity>(
          label: "Etnia do paciente",
          items: Ethnicity.values,
          itemLabel: (type) => type.label,
          value: patient.ethnicity,
          onChanged: (value) {
            patient.ethnicity = value;
          },
        ),

        const SectionTitleComponent(title: "Contexto da Ocorrência"),

        TextfFieldComponent(
          label: "Queixa principal",
          maxLines: 3,
          controller: mainComplaintController,
          onChanged: (value) {
            patient.mainComplaint = value;
          },
        ),

        TextfFieldComponent(
          label: "Ambiente do evento",
          maxLines: 3,
          controller: eventSituationController,
          onChanged: (value) {
            patient.eventSituation = value;
          },
        ),

        TextfFieldComponent(
          label: "Local onde paciente foi encontrado",
          maxLines: 3,
          controller: pacientLocWhenFoundController,
          onChanged: (value) {
            patient.pacientLocWhenFound = value;
          },
        ),

        TextfFieldComponent(
          label: "Vestes do paciente",
          maxLines: 3,
          controller: pacientClothesWhenFoundController,
          onChanged: (value) {
            patient.pacientClothesWhenFound = value;
          },
        ),

        const SectionTitleComponent(title: "Classificação e Gravidade Inicial"),

        DropDownComponent<RiscClassification>(
          label: "Classificação de Risco",
          items: RiscClassification.values,
          itemLabel: (type) => type.label,
          value: patient.riscClassification,
          onChanged: (value) {
            patient.riscClassification = value;
          },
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
            Radio(
              value: true,
              groupValue: patient.isBleeding,
              onChanged: (_) {
                setState(() {
                  patient.isBleeding = true;
                });
              },
            ),
            const Text("Sim", style: TextStyle(fontSize: 10)),
            Radio(
              value: false,
              groupValue: patient.isBleeding,
              onChanged: (_) {
                setState(() {
                  patient.isBleeding = false;
                });
              },
            ),
            const Text("Não", style: TextStyle(fontSize: 10)),
          ],
        ),

        const SectionTitleComponent(title: "Avaliação Neurológica (Glasgow)"),

        DropDownComponent<EyeOpening>(
          label: "Abertura ocular (O)",
          items: EyeOpening.values,
          itemLabel: (type) => type.label,
          value: patient.eyeOpening,
          onChanged: (value) {
            patient.eyeOpening = value;
          },
        ),

        DropDownComponent<VerbalResponse>(
          label: "Resposta verbal (V)",
          items: VerbalResponse.values,
          itemLabel: (type) => type.label,
          value: patient.verbalResponse,
          onChanged: (value) {
            patient.verbalResponse = value;
          },
        ),

        DropDownComponent<MotorResponse>(
          label: "Resposta motora (M)",
          items: MotorResponse.values,
          itemLabel: (type) => type.label,
          value: patient.motorResponse,
          onChanged: (value) {
            patient.motorResponse = value;
          },
        ),

        DropDownComponent<PupillaryReactivity>(
          label: "Reatividade pupilar (P)",
          items: PupillaryReactivity.values,
          itemLabel: (type) => type.label,
          value: patient.pupillaryReactivity,
          onChanged: (value) {
            patient.pupillaryReactivity = value;
          },
        ),

        const SectionTitleComponent(title: "Sinais Vitais"),

        TextfFieldComponent(
          label: "Pressão arterial (mmHg)",
          controller: bloodPressureMmHgController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.bloodPressureMmHg = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Pressão de pulso (mmHg)",
          controller: pulsePressureMmHgController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.pulsePressureMmHg = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Frequência cardíaca (bpm)",
          controller: heartRateBpmController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.heartRateBpm = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Frequência respiratória (rpm)",
          controller: respiratoryRateMrmController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.respiratoryRateMrm = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Glicemia capilar (mg/dL)",
          controller: capillaryBloodGlucoseMgDLController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.capillaryBloodGlucoseMgDL = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Oximetria de pulso (%)",
          controller: pulseOximetryPercentController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.pulseOximetryPercent = int.tryParse(value ?? "");
          },
        ),

        TextfFieldComponent(
          label: "Temperatura (°C)",
          controller: temperatureCController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            patient.temperatureC = int.tryParse(value ?? "");
          },
        ),

        const SectionTitleComponent(title: "Histórico Clínico"),

        TextfFieldComponent(
          label: "Doenças pré-existentes",
          controller: preExistingConditionsController,
          maxLines: 3,
          onChanged: (value) {
            patient.preExistingConditions = value;
          },
        ),

        TextfFieldComponent(
          label: "Medicamentos usados diariamente",
          controller: dailyMedicationsController,
          maxLines: 3,
          onChanged: (value) {
            patient.dailyMedications = value;
          },
        ),

        TextfFieldComponent(
          label: "Alergias",
          controller: allergiesController,
          maxLines: 3,
          onChanged: (value) {
            patient.allergies = value;
          },
        ),

        TextfFieldComponent(
          label: "Realiza algum tratamento?",
          controller: undergoingTreatmentController,
          maxLines: 3,
          onChanged: (value) {
            patient.undergoingTreatment = value;
          },
        ),

        TextfFieldComponent(
          label: "Horário da última refeição",
          hintText:  "_ _ : _ _",
          controller: lastMealTimeController,
          onChanged: (value) {
            patient.lastMealTime = value;
          },
        ),

        const SectionTitleComponent(title: "Condições Específicas"),

        DropDownComponent<Pregnant>(
          label: "Está grávida?",
          items: Pregnant.values,
          itemLabel: (type) => type.label,
          value: patient.pregnant,
          onChanged: (value) {
            patient.pregnant = value;
          },
        ),

        const SectionTitleComponent(title: "Observações Gerais"),

        TextfFieldComponent(
          label: "Outras informações",
          maxLines: 4,
          controller: otherInformationController,
          onChanged: (value) {
            patient.otherInformation = value;
          },
        ),
      ],
    );
  }
}

enum BloodType {
  aPositive("A+"),
  aNegative("A-"),
  bPositive("B+"),
  bNegative("B-"),
  abPositive("AB+"),
  abNegative("AB-"),
  oPositive("O+"),
  oNegative("O-");

  final String label;

  const BloodType(this.label);
}

enum BiologicalSex {
  male("Masculino"),
  female("Feminino");

  final String label;

  const BiologicalSex(this.label);
}

enum DocumentType {
  cin("CIN"),
  rg("RG"),
  cpf("CPF"),
  passaport("Passaporte"),
  jobRecords("Carteira de trabalho");

  final String label;

  const DocumentType(this.label);
}

enum Ethnicity {
  branca("Branca"),
  preta("Preta"),
  parda("Parda"),
  amarela("Amarela"),
  indigena("Indígena");

  final String label;

  const Ethnicity(this.label);
}

enum RiscClassification {
  blue("Azul"),
  green("Verde"),
  yellow("Amarela"),
  orange("Laranja"),
  red("Vermelha");

  final String label;

  const RiscClassification(this.label);
}

enum EyeOpening {
  espontaneo("(4) Espontâneo"),
  paraSoar("(3) Para soar"),
  pressionar("(2) Pressionar"),
  nenhum("(1) Nenhum"),
  naoTestavel("(NT) Não testável");

  final String label;

  const EyeOpening(this.label);
}

enum VerbalResponse {
  oriented("(5) Orientado"),
  confusedConversation("(4) Conversa confusa"),
  words("(3) Palavras"),
  sounds("(2) Sons"),
  none("(1) Nenhum"),
  notTestable("(NT) Não testável");

  final String label;

  const VerbalResponse(this.label);
}

enum MotorResponse {
  obeysCommands("(6) Obedece a comandos"),
  localizing("(5) Localizando"),
  normalFlexion("(4) Flexão normal"),
  abnormalFlexion("(3) Flexão anormal"),
  extension("(2) Extensão"),
  none("(1) Nenhum"),
  notTestable("(NT) Não testável");

  final String label;

  const MotorResponse(this.label);
}

enum PupillaryReactivity {
  bothReact("(0) Ambas reagem"),
  oneDoesNotReact("(1) Uma não reage"),
  noneReact("(2) Nenhuma reage");

  final String label;

  const PupillaryReactivity(this.label);
}

enum Pregnant {
  yes("Sim"),
  maybe("Talvez"),
  no("Não");

  final String label;

  const Pregnant(this.label);
}

class PatientModel {
  String id;
  String? name;
  int? age;
  DateTime? dateOfBirth;
  BloodType? bloodType;
  BiologicalSex? biologicalSex;
  DocumentType? documentType;
  String? documentNumber;
  Ethnicity? ethnicity;
  String? mainComplaint;
  String? eventSituation;
  String? pacientLocWhenFound;
  String? pacientClothesWhenFound;
  RiscClassification? riscClassification;
  bool? isBleeding;
  EyeOpening? eyeOpening;
  VerbalResponse? verbalResponse;
  MotorResponse? motorResponse;
  PupillaryReactivity? pupillaryReactivity;
  int? bloodPressureMmHg;
  int? pulsePressureMmHg;
  int? heartRateBpm;
  int? respiratoryRateMrm;
  int? capillaryBloodGlucoseMgDL;
  int? pulseOximetryPercent;
  int? temperatureC;
  String? preExistingConditions;
  String? dailyMedications;
  String? allergies;
  String? undergoingTreatment;
  String? lastMealTime;
  Pregnant? pregnant;
  String? otherInformation;
  bool needsHospital = false;

  PatientModel({
  required this.id,
  this.name,
  this.age,
  this.dateOfBirth,
  this.bloodType,
  this.biologicalSex,
  this.documentType,
  this.documentNumber,
  this.ethnicity,
  this.mainComplaint,
  this.eventSituation,
  this.pacientLocWhenFound,
  this.pacientClothesWhenFound,
  this.riscClassification,
  this.isBleeding,
  this.eyeOpening,
  this.verbalResponse,
  this.motorResponse,
  this.pupillaryReactivity,
  this.bloodPressureMmHg,
  this.pulsePressureMmHg,
  this.heartRateBpm,
  this.respiratoryRateMrm,
  this.capillaryBloodGlucoseMgDL,
  this.pulseOximetryPercent,
  this.temperatureC,
  this.preExistingConditions,
  this.dailyMedications,
  this.allergies,
  this.undergoingTreatment,
  this.lastMealTime,
  this.pregnant,
  this.otherInformation,
  this.needsHospital = false,
});

  factory PatientModel.fromJson(Map<String, dynamic> json) {
  return PatientModel(
    id: json['id'],
    name: json['name'],
    age: json['age'],

    dateOfBirth: json['dateOfBirth'] != null
        ? DateTime.parse(json['dateOfBirth'])
        : null,

    bloodType: json['bloodType'] != null
        ? BloodType.values.byName(json['bloodType'])
        : null,

    biologicalSex: json['biologicalSex'] != null
        ? BiologicalSex.values.byName(json['biologicalSex'])
        : null,

    documentType: json['documentType'] != null
        ? DocumentType.values.byName(json['documentType'])
        : null,

    documentNumber: json['documentNumber'],

    ethnicity: json['ethnicity'] != null
        ? Ethnicity.values.byName(json['ethnicity'])
        : null,

    mainComplaint: json['mainComplaint'],
    eventSituation: json['eventSituation'],
    pacientLocWhenFound: json['pacientLocWhenFound'],
    pacientClothesWhenFound: json['pacientClothesWhenFound'],

    riscClassification: json['riscClassification'] != null
        ? RiscClassification.values.byName(json['riscClassification'])
        : null,

    isBleeding: json['isBleeding'],

    eyeOpening: json['eyeOpening'] != null
        ? EyeOpening.values.byName(json['eyeOpening'])
        : null,

    verbalResponse: json['verbalResponse'] != null
        ? VerbalResponse.values.byName(json['verbalResponse'])
        : null,

    motorResponse: json['motorResponse'] != null
        ? MotorResponse.values.byName(json['motorResponse'])
        : null,

    pupillaryReactivity: json['pupillaryReactivity'] != null
        ? PupillaryReactivity.values.byName(json['pupillaryReactivity'])
        : null,

    bloodPressureMmHg: json['bloodPressureMmHg'],
    pulsePressureMmHg: json['pulsePressureMmHg'],
    heartRateBpm: json['heartRateBpm'],
    respiratoryRateMrm: json['respiratoryRateMrm'],
    capillaryBloodGlucoseMgDL: json['capillaryBloodGlucoseMgDL'],
    pulseOximetryPercent: json['pulseOximetryPercent'],
    temperatureC: json['temperatureC'],

    preExistingConditions: json['preExistingConditions'],
    dailyMedications: json['dailyMedications'],
    allergies: json['allergies'],
    undergoingTreatment: json['undergoingTreatment'],
    lastMealTime: json['lastMealTime'],

    pregnant: json['pregnant'] != null
        ? Pregnant.values.byName(json['pregnant'])
        : null,

    otherInformation: json['otherInformation'],

    needsHospital: json['needsHospital'] ?? false,
  );
}

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'bloodType': bloodType?.name,
      'biologicalSex': biologicalSex?.name,
      'documentType': documentType?.name,
      'documentNumber': documentNumber,
      'ethnicity': ethnicity?.name,
      'mainComplaint': mainComplaint,
      'eventSituation': eventSituation,
      'pacientLocWhenFound': pacientLocWhenFound,
      'pacientClothesWhenFound': pacientClothesWhenFound,
      'riscClassification': riscClassification?.name,
      'isBleeding': isBleeding,
      'eyeOpening': eyeOpening?.name,
      'verbalResponse': verbalResponse?.name,
      'motorResponse': motorResponse?.name,
      'pupillaryReactivity': pupillaryReactivity?.name,
      'bloodPressureMmHg': bloodPressureMmHg,
      'pulsePressureMmHg': pulsePressureMmHg,
      'heartRateBpm': heartRateBpm,
      'respiratoryRateMrm': respiratoryRateMrm,
      'capillaryBloodGlucoseMgDL': capillaryBloodGlucoseMgDL,
      'pulseOximetryPercent': pulseOximetryPercent,
      'temperatureC': temperatureC,
      'preExistingConditions': preExistingConditions,
      'dailyMedications': dailyMedications,
      'allergies': allergies,
      'undergoingTreatment': undergoingTreatment,
      'lastMealTime': lastMealTime,
      'pregnant': pregnant?.name,
      'otherInformation': otherInformation,
      'needsHospital': needsHospital,
    };
  }
}

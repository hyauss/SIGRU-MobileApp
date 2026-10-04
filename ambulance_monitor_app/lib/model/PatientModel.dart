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
    id: json['id']?.toString() ?? '',
    name: json['name']?.toString(),
    age: json['age'] is int
        ? json['age'] as int
        : int.tryParse(json['age']?.toString() ?? ''),

    dateOfBirth: json['dateOfBirth'] != null
        ? DateTime.tryParse(json['dateOfBirth'].toString())
        : null,

    bloodType: (json['bloodType'] != null && json['bloodType'].toString().trim().isNotEmpty)
        ? BloodType.values.asNameMap()[json['bloodType'].toString()]
        : null,

    biologicalSex: (json['biologicalSex'] != null && json['biologicalSex'].toString().trim().isNotEmpty)
        ? BiologicalSex.values.asNameMap()[json['biologicalSex'].toString()]
        : null,

    documentType: (json['documentType'] != null && json['documentType'].toString().trim().isNotEmpty)
        ? DocumentType.values.asNameMap()[json['documentType'].toString()]
        : null,

    documentNumber: json['documentNumber']?.toString(),

    ethnicity: (json['ethnicity'] != null && json['ethnicity'].toString().trim().isNotEmpty)
        ? Ethnicity.values.asNameMap()[json['ethnicity'].toString()]
        : null,

    mainComplaint: json['mainComplaint']?.toString(),
    eventSituation: json['eventSituation']?.toString(),
    pacientLocWhenFound: json['pacientLocWhenFound']?.toString(),
    pacientClothesWhenFound: json['pacientClothesWhenFound']?.toString(),

    riscClassification: (json['riscClassification'] != null && json['riscClassification'].toString().trim().isNotEmpty)
        ? RiscClassification.values.asNameMap()[json['riscClassification'].toString()]
        : null,

    isBleeding: json['isBleeding'] as bool?,

    eyeOpening: (json['eyeOpening'] != null && json['eyeOpening'].toString().trim().isNotEmpty)
        ? EyeOpening.values.asNameMap()[json['eyeOpening'].toString()]
        : null,

    verbalResponse: (json['verbalResponse'] != null && json['verbalResponse'].toString().trim().isNotEmpty)
        ? VerbalResponse.values.asNameMap()[json['verbalResponse'].toString()]
        : null,

    motorResponse: (json['motorResponse'] != null && json['motorResponse'].toString().trim().isNotEmpty)
        ? MotorResponse.values.asNameMap()[json['motorResponse'].toString()]
        : null,

    pupillaryReactivity: (json['pupillaryReactivity'] != null && json['pupillaryReactivity'].toString().trim().isNotEmpty)
        ? PupillaryReactivity.values.asNameMap()[json['pupillaryReactivity'].toString()]
        : null,

    bloodPressureMmHg: json['bloodPressureMmHg'] is int
        ? json['bloodPressureMmHg'] as int
        : int.tryParse(json['bloodPressureMmHg']?.toString() ?? ''),
    pulsePressureMmHg: json['pulsePressureMmHg'] is int
        ? json['pulsePressureMmHg'] as int
        : int.tryParse(json['pulsePressureMmHg']?.toString() ?? ''),
    heartRateBpm: json['heartRateBpm'] is int
        ? json['heartRateBpm'] as int
        : int.tryParse(json['heartRateBpm']?.toString() ?? ''),
    respiratoryRateMrm: json['respiratoryRateMrm'] is int
        ? json['respiratoryRateMrm'] as int
        : int.tryParse(json['respiratoryRateMrm']?.toString() ?? ''),
    capillaryBloodGlucoseMgDL: json['capillaryBloodGlucoseMgDL'] is int
        ? json['capillaryBloodGlucoseMgDL'] as int
        : int.tryParse(json['capillaryBloodGlucoseMgDL']?.toString() ?? ''),
    pulseOximetryPercent: json['pulseOximetryPercent'] is int
        ? json['pulseOximetryPercent'] as int
        : int.tryParse(json['pulseOximetryPercent']?.toString() ?? ''),
    temperatureC: json['temperatureC'] is int
        ? json['temperatureC'] as int
        : int.tryParse(json['temperatureC']?.toString() ?? ''),

    preExistingConditions: json['preExistingConditions']?.toString(),
    dailyMedications: json['dailyMedications']?.toString(),
    allergies: json['allergies']?.toString(),
    undergoingTreatment: json['undergoingTreatment']?.toString(),
    lastMealTime: json['lastMealTime']?.toString(),

    pregnant: (json['pregnant'] != null && json['pregnant'].toString().trim().isNotEmpty)
        ? Pregnant.values.asNameMap()[json['pregnant'].toString()]
        : null,

    otherInformation: json['otherInformation']?.toString(),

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

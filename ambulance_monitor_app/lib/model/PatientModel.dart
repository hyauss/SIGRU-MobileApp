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

  PatientModel({required this.id, this.name, this.age, this.dateOfBirth, this.bloodType, this.biologicalSex, this.documentNumber, this.ethnicity, this.mainComplaint, this.eventSituation,
  this.pacientLocWhenFound, this.needsHospital = false});
}

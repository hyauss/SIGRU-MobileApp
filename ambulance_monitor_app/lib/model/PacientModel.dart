

enum BloodType {
  aPositive,
  aNegative,
  bPositive,
  bNegative,
  abPositive,
  abNegative,
  oPositive,
  oNegative,
}

extension BloodTypeLabel on BloodType {
  String get label {
    switch (this) {
      case BloodType.aPositive:
        return 'A+';
      case BloodType.aNegative:
        return 'A-';
      case BloodType.bPositive:
        return 'B+';
      case BloodType.bNegative:
        return 'B-';
      case BloodType.abPositive:
        return 'AB+';
      case BloodType.abNegative:
        return 'AB-';
      case BloodType.oPositive:
        return 'O+';
      case BloodType.oNegative:
        return 'O-';
    }
  }
}

enum BiologicalSex {
  male,
  female
}

enum DocumentType {
  cin,
  rg,
  cpf,
  passaport,
  jobRecords,
}

enum Ethnicity{
  branca,
  preta,
  parda,
  amarela,
  indigena,
}

enum RiscClassification{
  blue,
  green,
  yellow,
  orange,
  red,
}
enum EyeOpening{
  espontaneo,
    paraSoar,
    pressionar,
    nenhum,
    naoTestavel,
}

enum VerbalResponse{
  oriented,
  confusedConversation,
  words,
  sounds,
  none,
  notTestable,
}

enum MotorResponse{
  obeysCommands,
  localizing,
  normalFlexion,
  abnormalFlexion,
  extension,
  none,
  notTestable,
}

enum PupillaryReactivity{
  bothReact,
  oneDoesNotReact,
  noneReact,
}

enum Pregnant{
  yes,
  maybe,
  no,
}


class PacientModel {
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

  
}

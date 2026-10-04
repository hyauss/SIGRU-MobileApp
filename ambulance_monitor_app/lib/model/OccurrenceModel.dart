import 'package:ambulance_monitor_app/model/PatientModel.dart';

enum OccurrenceType {
  NEW,
  ONGOING,
}
enum ConclusionType{
  hospitalVagaZero("Transporte imediato"),
  hospitalVagaNormal("Transporte imediato"),
  inPlace("Tratamento no local");
  
  final String label;

  const ConclusionType(this.label);
}
class OccurrenceModel {
  final String id;
  final OccurrenceType occurrenceType;
  final DateTime timeOfOccurrence;
  final String address;
  final String emergencyMotive;
  final String emergencyNature;
  final String observations;
  List<PatientModel> victims;
  ConclusionType? conclusionType;
  String? hospital;
  String? hospitalLocation;

  int get numberOfVictims => victims.length;

  OccurrenceModel({
    required this.id,
    required this.occurrenceType,
    required this.timeOfOccurrence,
    required this.address,
    required this.victims,
    required this.emergencyMotive,
    required this.emergencyNature,
    required this.observations,
    this.conclusionType,
    this.hospital,
    this.hospitalLocation,
  });

  factory OccurrenceModel.fromJson(Map<String, dynamic> json) {
    final rawConclusion = json['conclusionType'];
    final rawHospital = json['hospital'];
    final rawHospitalLocation = json['hospitalLocation'];
    final rawOccurrenceType = json['occurrenceType'];
    final rawTime = json['timeOfOccurrence'];
    final rawVictims = json['victims'];

    return OccurrenceModel(
      id: json['id']?.toString() ?? '',
      occurrenceType: (rawOccurrenceType != null &&
              rawOccurrenceType.toString().trim().isNotEmpty)
          ? (OccurrenceType.values.asNameMap()[rawOccurrenceType.toString()] ??
              OccurrenceType.ONGOING)
          : OccurrenceType.ONGOING,
      timeOfOccurrence: rawTime != null
          ? (DateTime.tryParse(rawTime.toString()) ?? DateTime.now())
          : DateTime.now(),
      address: json['address']?.toString() ?? '',
      emergencyMotive: json['emergencyMotive']?.toString() ?? '',
      emergencyNature: json['emergencyNature']?.toString() ?? '',
      observations: json['observations']?.toString() ?? '',
      victims: rawVictims is List
          ? rawVictims
              .whereType<Map>()
              .map((victim) => PatientModel.fromJson(
                  Map<String, dynamic>.from(victim)))
              .toList()
          : [],
      conclusionType: (rawConclusion != null &&
              rawConclusion.toString().trim().isNotEmpty)
          ? ConclusionType.values.asNameMap()[rawConclusion.toString()]
          : null,
      hospital: (rawHospital != null &&
              rawHospital.toString().trim().isNotEmpty)
          ? rawHospital.toString()
          : null,
      hospitalLocation: (rawHospitalLocation != null &&
              rawHospitalLocation.toString().trim().isNotEmpty)
          ? rawHospitalLocation.toString()
          : null,
    );
  }
}

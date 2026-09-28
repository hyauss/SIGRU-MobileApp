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
  final int numberOfVictims;
  final String emergencyMotive;
  final String emergencyNature;
  final String observations;
  List<PatientModel> victims;
  ConclusionType? conclusionType;
  String? hospital;
  String? hospitalLocation;

  OccurrenceModel({
   required this.id,
    required this.occurrenceType,
    required this.timeOfOccurrence,
    required this.address,
    required this.numberOfVictims,
    required this.victims,
    required this.emergencyMotive,
    required this.emergencyNature,
    required this.observations,
    this.conclusionType,
    this.hospital,
    this.hospitalLocation,
  });

  factory OccurrenceModel.fromJson(Map<String, dynamic> json) {
    return OccurrenceModel(
      id: json['id'],
      occurrenceType: OccurrenceType.values.byName(
        json['occurrenceType'],
      ),
      timeOfOccurrence: DateTime.parse(
        json['timeOfOccurrence'],
      ),
      address: json['address'],
      numberOfVictims: json['numberOfVictims'],
      emergencyMotive: json['emergencyMotive'],
      emergencyNature: json['emergencyNature'],
      observations: json['observations'],
      victims: (json['victims'] as List)
          .map((victim) => PatientModel.fromJson(victim))
          .toList(),
      conclusionType: json['conclusionType'] != null
          ? ConclusionType.values.byName(json['conclusionType'])
          : null,
      hospital: json['hospital'],
      hospitalLocation: json['hospitalLocation'],
    );
  }
}

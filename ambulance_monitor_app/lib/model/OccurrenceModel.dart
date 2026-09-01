import 'package:ambulance_monitor_app/model/PatientModel.dart';

enum OccurrenceType {
  NEW,
  ONGOING,
}
enum ConclusionType{
  hospitalManyVagaZero("Transporte imediato"),
  hospitalOnlyVagaZero("Transporte imediato"),
  hospitalManyVagaNormal("Transporte imediato"),
  hospitalOnlyVagaNormal("Transporte imediato"),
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
}

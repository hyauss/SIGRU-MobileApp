import 'package:ambulance_monitor_app/model/PatientModel.dart';

enum OccurrenceType {
  NEW,
  ONGOING,
}

class OccurrenceModel {
  final String id;
  final OccurrenceType occurrenceType;
  final DateTime timeOfOccurrence;
  final String address;
  int numberOfVictims;
  final String emergencyMotive;
  final String emergencyNature;
  final String observations;
  List<PatientModel> victims;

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
  });
}

enum OccurrenceType {
  NEW,
  ONGOING,
}

class Occurrencemodel {
  final String id;
  final OccurrenceType occurrenceType;
  final DateTime timeOfOccurrence;
  final String address;
  final int numberOfVictims;
  final String emergencyMotive;
  final String emergencyNature;
  final String observations;

  Occurrencemodel({
    required this.id,
    required this.occurrenceType,
    required this.timeOfOccurrence,
    required this.address,
    required this.numberOfVictims,
    required this.emergencyMotive,
    required this.emergencyNature,
    required this.observations,
  });
}

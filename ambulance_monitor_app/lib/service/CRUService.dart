import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';

class CRUService {
  getOccurrence() {
    final occurence = Occurrencemodel(id: "123131", occurrenceType: OccurrenceType.ONGOING, timeOfOccurrence: DateTime.now(), address: "asdsdsadas", numberOfVictims: 2, emergencyMotive: "asdad", emergencyNature: "asdsadas", observations: "lalalalala");
    return occurence;
  }
}

import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';

class CRUService {
  var occurence = OccurrenceModel(id: "123131", occurrenceType: OccurrenceType.ONGOING, timeOfOccurrence: DateTime.now(), address: "asdsdsadas", numberOfVictims: 2, victims: [], emergencyMotive: "asdad", emergencyNature: "asdsadas", observations: "lalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalala");
  getOccurrence() {
    return occurence;
  }
}

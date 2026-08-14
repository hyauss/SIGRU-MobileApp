import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';

class CRUService {
  getOccurrence() {
    final occurence = Occurrencemodel(id: "123123213", occurrenceType: "NEW");
    return occurence;
  }
}

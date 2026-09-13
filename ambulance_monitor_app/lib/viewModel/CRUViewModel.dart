import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:flutter/foundation.dart';

class CRUViewModel extends ChangeNotifier {
  final CRUService cruService;

  CRUViewModel(this.cruService);

  OccurrenceModel loadOcorrence() {
    var response = cruService.getOccurrence();
    return response;
  }

  void addPatient(PatientModel patient) {
    var occurrence = loadOcorrence();
    occurrence.victims.add(patient);
    notifyListeners();
  }

  void removePatient(PatientModel patient) {
    var occurrence = loadOcorrence();
    if (occurrence.victims.length <= 1) return;
    occurrence.victims.remove(patient);
    notifyListeners();
  }

  void notifyPatientChanged() {
    notifyListeners();
  }
}

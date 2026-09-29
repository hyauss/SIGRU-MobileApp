import 'dart:async';

import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:flutter/foundation.dart';

class CRUViewModel extends ChangeNotifier {
  final CRUService cruService;
  StreamSubscription? _occurrenceSubscription;
  OccurrenceModel? occurrence;

  CRUViewModel(this.cruService);

  void loadOccurrence(String ambulanceId) {
    _occurrenceSubscription = cruService.connect(ambulanceId).listen((
      newOccurrence,
    ) {
      occurrence = newOccurrence;
      notifyListeners();
    });
  }

  void addPatient(PatientModel patient) {
    if (occurrence == null) {
      return;
    } else {
      occurrence!.victims.add(patient);
      notifyListeners();
    }
  }

  void removePatient(PatientModel patient) {
    if (occurrence == null) {
      return;
    }else{
      if (occurrence!.victims.length <= 1) return;
      occurrence!.victims.remove(patient);
      notifyListeners();
    }
  }

  void notifyPatientChanged() {
    notifyListeners();
  }

  void disconnect(){
    cruService.disconnect();
  }
}

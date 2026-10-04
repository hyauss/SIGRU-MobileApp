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

Future<void> loadOccurrence(String ambulancePlate) async {
  final stream = await cruService.connect(ambulancePlate);

  _occurrenceSubscription = stream.listen((newOccurrence) {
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
    _occurrenceSubscription?.cancel();
    _occurrenceSubscription = null;
    cruService.disconnect();
    occurrence = null;
    notifyListeners();
  }

  Future<void> reportInability(String motive) async {
    await cruService.reportInability(motive);
    notifyListeners();
  }
}

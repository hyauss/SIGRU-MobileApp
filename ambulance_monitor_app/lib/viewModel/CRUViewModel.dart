import 'dart:async';

import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:flutter/foundation.dart';

class CRUViewModel extends ChangeNotifier {
  final CRUService cruService;
  StreamSubscription? _occurrenceSubscription;
  OccurrenceModel? occurrence;
  bool isLoading = false;

  CRUViewModel(this.cruService);

  Future<void> fetchOccurrence([String? ambulancePlate]) async {
    isLoading = true;
    notifyListeners();

    try {
      occurrence = await cruService.getOccurrenceByPlate(ambulancePlate);
    } catch (e) {
      debugPrint("Erro ao buscar ocorrência: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadOccurrence([String? ambulancePlate]) async {
    try {
      final stream = await cruService.connect(ambulancePlate);
      await _occurrenceSubscription?.cancel();
      _occurrenceSubscription = stream.listen((newOccurrence) {
        occurrence = newOccurrence;
        notifyListeners();
      });
    } catch (e) {
      debugPrint("Erro ao conectar WebSocket da CRU: $e");
    }
  }

  Future<void> addPatient(PatientModel patient) async {
    if (occurrence == null) {
      return;
    } else {
      occurrence!.victims.add(patient);
      notifyListeners();
      await cruService.updatePatients(occurrence!.victims);
    }
  }

  Future<void> removePatient(PatientModel patient) async {
    if (occurrence == null) {
      return;
    } else {
      if (occurrence!.victims.length <= 1) return;
      occurrence!.victims.remove(patient);
      notifyListeners();
      await cruService.updatePatients(occurrence!.victims);
    }
  }

  Future<void> notifyPatientChanged() async {
    notifyListeners();
    if (occurrence != null) {
      await cruService.updatePatients(occurrence!.victims);
    }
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

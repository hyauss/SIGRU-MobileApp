import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:flutter/foundation.dart';

class AmbulanceViewModel extends ChangeNotifier {
  final AmbulanceService ambulanceService;

  AmbulanceViewModel(this.ambulanceService);

  Future<AmbulanceStatus> getAvailability() async {
    return await ambulanceService.getAvailability();
  }

  Future<void> setAvailability(AmbulanceStatus availability, [String? occurrenceId]) async {
    await ambulanceService.setAvailability(availability, occurrenceId);
    notifyListeners();
  }

  Future<void> finalizarPassagemCaso() async {
    await ambulanceService.finalizarPassagemCaso();
  }

}

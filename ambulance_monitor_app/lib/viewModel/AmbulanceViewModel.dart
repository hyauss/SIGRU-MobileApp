import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:flutter/foundation.dart';

class AmbulanceViewModel extends ChangeNotifier {
  final AmbulanceService ambulanceService;

  AmbulanceViewModel(this.ambulanceService);

  AmbulanceStatus getAvailability() {
    return ambulanceService.getAvailability();
  }

  Future<void>  setAvailability(AmbulanceStatus availability) async {
    await ambulanceService.setAvailability(availability);
    notifyListeners();
  }

}

import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:flutter/foundation.dart';

class AmbulanceViewModel extends ChangeNotifier {
  final AmbulanceService ambulanceService;

  AmbulanceViewModel(this.ambulanceService);

  AmbulanceStatus getAvailability() {
    return ambulanceService.getAvailability();
  }

  void setAvailability(AmbulanceStatus availability){
    ambulanceService.setAvailability(availability);
    notifyListeners();
  }

}

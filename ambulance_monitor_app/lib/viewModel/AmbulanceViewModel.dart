import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:flutter/foundation.dart';

class AmbulanceViewModel extends ChangeNotifier {
  
  var isAvalible = AmbulanceStatus.available;

  AmbulanceStatus getAvailability() {
    return isAvalible;
  }

  void setAvailability(AmbulanceStatus availability){
    isAvalible = availability;
    notifyListeners();
  }

}

import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';

class AmbulanceService {
  Ambulancemodel ambulancemodel = Ambulancemodel(isAvalible: AmbulanceStatus.available, pacients:[]);

  AmbulanceStatus getAvailability(){
    return ambulancemodel.isAvalible;
  }

  setAvailability(AmbulanceStatus availability){
    ambulancemodel.isAvalible = availability;
  }
}

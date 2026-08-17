import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';

class AmbulanceService {
  Ambulancemodel ambulancemodel = Ambulancemodel(isAvalible: AmbulanceStatus.available, pacients:[]);

  getAvailability(){
    ambulancemodel.isAvalible;
  }

  setAvailability(AmbulanceStatus availability){
    ambulancemodel.isAvalible = availability;
  }
}

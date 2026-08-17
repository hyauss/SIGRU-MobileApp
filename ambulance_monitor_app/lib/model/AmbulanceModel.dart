import 'package:ambulance_monitor_app/model/PacientModel.dart';

enum AmbulanceStatus { available, notAvailable, inRoute, triage }

class Ambulancemodel {
  AmbulanceStatus isAvalible;
  List<PacientModel>? pacients;

  Ambulancemodel({required this.isAvalible, required this.pacients});
}



enum AmbulanceStatus { available, notAvailable, inRoute, triage }

class Ambulancemodel {
  AmbulanceStatus isAvalible;
  Ambulancemodel({required this.isAvalible});
}

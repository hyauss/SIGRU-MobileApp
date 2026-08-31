

enum AmbulanceStatus { available, notAvailable, inRoute, triage, awaitingMedicalReguladtor}

class Ambulancemodel {
  AmbulanceStatus isAvalible;
  Ambulancemodel({required this.isAvalible});
}

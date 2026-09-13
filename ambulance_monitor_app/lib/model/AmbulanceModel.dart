

enum AmbulanceStatus { available, notAvailable, inRoute, triage, awaitingMedicalReguladtor, localTreatment, inHospitalRoute, awaitinHospitalBed, caseHandover, replenishingMaterials
}

class Ambulancemodel {
  AmbulanceStatus isAvalible;
  Ambulancemodel({required this.isAvalible});
}

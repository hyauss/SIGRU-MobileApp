import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';

class CRUService {
  var occurence = OccurrenceModel(conclusionType: ConclusionType.hospitalManyVagaZero,hospital: "asdasdas",hospitalLocation: "Rua Exemplo, número 123, Bairro, Cidade, Estado - 12345-789",id: "123131", occurrenceType: OccurrenceType.ONGOING, timeOfOccurrence: DateTime.now(), address: "asdsdsadas", numberOfVictims: 2, victims: [PatientModel(name: "Pedro",id: "1",needsHospital: true),PatientModel(name: "Alan",id: "2",needsHospital: true)], emergencyMotive: "asdad", emergencyNature: "asdsadas", observations: "lalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalala");
  getOccurrence() {
    return occurence;
  }
}

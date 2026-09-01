import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';

class CRUService {
  var occurence = OccurrenceModel(conclusionType: ConclusionType.hospitalManyVagaNormal,hospital: "asdasdas",hospitalLocation: "Rua Exemplo, número 123, Bairro, Cidade, Estado - 12345-789",id: "123131", occurrenceType: OccurrenceType.ONGOING, timeOfOccurrence: DateTime.now(), address: "asdsdsadas", numberOfVictims: 2, victims: [], emergencyMotive: "asdad", emergencyNature: "asdsadas", observations: "lalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalala");
  getOccurrence() {
    return occurence;
  }
}

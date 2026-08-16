import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:flutter/foundation.dart';

class CRUViewModel extends ChangeNotifier {
  final CRUService cruService;

  CRUViewModel(this.cruService);

  loadOcorrence() {
    var response = cruService.getOccurrence();
    return response;
    }
  }
  

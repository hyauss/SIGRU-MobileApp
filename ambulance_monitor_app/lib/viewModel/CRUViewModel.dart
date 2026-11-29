import 'dart:async';

import 'package:uuid/uuid.dart';

import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/model/OccurrenceModel.dart';
import 'package:ambulance_monitor_app/model/PatientModel.dart';
import 'package:ambulance_monitor_app/service/AmbulanceService.dart';
import 'package:ambulance_monitor_app/service/CRUService.dart';
import 'package:flutter/foundation.dart';

class CRUViewModel extends ChangeNotifier {
  final CRUService cruService;
  final AmbulanceService? ambulanceService;
  StreamSubscription? _occurrenceSubscription;
  OccurrenceModel? occurrence;
  bool isLoading = false;
  bool ambulanceReleasedByRO = false;

  bool _isManuallyDisconnected = false;
  Timer? _reconnectTimer;
  int _reconnectDelaySeconds = 2;

  void Function(OccurrenceModel cancelledOccurrence)? onOccurrenceCancelled;

  CRUViewModel(this.cruService, {this.ambulanceService}) {
    cruService.onAmbulanceReleased = () {
      ambulanceReleasedByRO = true;
      occurrence = null;
      notifyListeners();
    };
  }

  void clearAmbulanceReleasedByRO() {
    ambulanceReleasedByRO = false;
  }

  void clearOccurrence() {
    occurrence = null;
    ambulanceReleasedByRO = false;
    notifyListeners();
  }

  Future<void> fetchOccurrence([String? ambulancePlate]) async {
    isLoading = true;
    notifyListeners();

    try {
      final fetched = await cruService.getOccurrenceByPlate(ambulancePlate);
      if (fetched != null && fetched.isCancelled) {
        await handleCancellation(fetched);
      } else {
        occurrence = fetched;
        if (occurrence != null) {
          inicializarPacientesPorQuantidade(
            occurrence!.quantidadeVitimas ?? 0,
          );
        }
      }
    } catch (e) {
      debugPrint("Erro ao buscar ocorrência: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _scheduleReconnect([String? ambulancePlate]) {
    if (_isManuallyDisconnected) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: _reconnectDelaySeconds), () {
      debugPrint('[CRUViewModel] Tentando reconectar WebSocket da CRU (intervalo: ${_reconnectDelaySeconds}s)...');
      loadOccurrence(ambulancePlate);
    });
    _reconnectDelaySeconds = (_reconnectDelaySeconds * 2).clamp(2, 30);
  }

  Future<void> loadOccurrence([String? ambulancePlate]) async {
    _isManuallyDisconnected = false;
    _reconnectTimer?.cancel();

    try {
      await _occurrenceSubscription?.cancel();
      _occurrenceSubscription = null;

      final stream = await cruService.connect(ambulancePlate);
      _reconnectDelaySeconds = 2; // Conexão estabelecida, reseta o intervalo de retry

      _occurrenceSubscription = stream.listen(
        (newOccurrence) async {
          if (newOccurrence.isCancelled) {
            debugPrint(
              '[CRUViewModel] Ocorrência ${newOccurrence.id} foi CANCELADA.',
            );

            await handleCancellation(newOccurrence);
          } else {
            occurrence = newOccurrence;

            inicializarPacientesPorQuantidade(
              newOccurrence.quantidadeVitimas ?? 0,
            );

            notifyListeners();
          }
        },
        onError: (error) {
          debugPrint('[CRUViewModel] Erro no WebSocket: $error');
          _scheduleReconnect(ambulancePlate);
        },
        onDone: () {
          debugPrint('[CRUViewModel] Conexão WebSocket encerrada.');
          _scheduleReconnect(ambulancePlate);
        },
      );
    } catch (e) {
      debugPrint('[CRUViewModel] Erro ao conectar WebSocket da CRU: $e');
      _scheduleReconnect(ambulancePlate);
    }
  }

  Future<void> handleCancellation(OccurrenceModel cancelledOccurrence) async {
    if (ambulanceService != null) {
      try {
        await ambulanceService!.setAvailability(AmbulanceStatus.available);
      } catch (e) {
        debugPrint("[CRUViewModel] Erro ao voltar status para available: $e");
      }
    }

    occurrence = null;
    notifyListeners();

    onOccurrenceCancelled?.call(cancelledOccurrence);
  }

  Future<void> cancelOccurrence({
    required String motivo,
    required String descricao,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      await cruService.cancelarOcorrencia(motivo: motivo, descricao: descricao);
      if (ambulanceService != null) {
        await ambulanceService!.setAvailability(AmbulanceStatus.available);
      }
      final cancelled = occurrence;
      occurrence = null;
      notifyListeners();

      if (cancelled != null) {
        onOccurrenceCancelled?.call(cancelled);
      }
    } catch (e) {
      debugPrint("Erro ao cancelar ocorrência: $e");
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addPatient(PatientModel patient) async {
    if (occurrence == null) {
      return;
    } else {
      occurrence!.victims.add(patient);
      notifyListeners();
      await cruService.updatePatients(occurrence!.victims);
    }
  }

  Future<void> removePatient(PatientModel patient) async {
    if (occurrence == null) {
      return;
    } else {
      if (occurrence!.victims.length <= 1) return;
      occurrence!.victims.remove(patient);
      notifyListeners();
      await cruService.updatePatients(occurrence!.victims);
    }
  }

  Future<void> notifyPatientChanged() async {
    notifyListeners();
    if (occurrence != null) {
      await cruService.updatePatients(occurrence!.victims);
    }
  }

  void disconnect(){
    _isManuallyDisconnected = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _occurrenceSubscription?.cancel();
    _occurrenceSubscription = null;
    cruService.disconnect();
    occurrence = null;
    ambulanceReleasedByRO = false;
    notifyListeners();
  }

  Future<void> reportInability(String motive) async {
    await cruService.reportInability(motive);
    notifyListeners();
  }

  /// Registra o abandono de cena pela vítima.
  ///
  /// Encerra a ocorrência no backend e disponibiliza a ambulância,
  /// exigindo a descrição do acontecimento.
  Future<void> abandonScene(String descricao) async {
    if (occurrence == null) {
      throw Exception('Nenhuma ocorrência em andamento.');
    }

    if (descricao.trim().isEmpty) {
      throw Exception('Explique o acontecimento.');
    }

    if (isLoading) {
      throw StateError('Já existe uma operação em andamento.');
    }

    isLoading = true;
    notifyListeners();

    try {
      await cruService.abandonScene(
        occurrenceId: occurrence!.id,
        motivo: descricao.trim(),
      );

      occurrence = null;
      ambulanceReleasedByRO = false;
      notifyListeners();
    } catch (e) {
      debugPrint('[CRUViewModel] Erro ao registrar abandono: $e');
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> completeTriage() async {
    if (occurrence == null) {
      throw Exception('Nenhuma ocorrência em andamento.');
    }

    await cruService.completeTriage(occurrence!.victims);
  }

  void inicializarPacientesPorQuantidade(int quantidadeVitimas) {
    final currentOccurrence = occurrence;

    if (currentOccurrence == null || quantidadeVitimas <= 0) {
        return;
    }

    final quantidadeAtual = currentOccurrence.victims.length;

    if (quantidadeAtual >= quantidadeVitimas) {
        return;
    }

    for (int i = quantidadeAtual; i < quantidadeVitimas; i++) {
        currentOccurrence.victims.add(
            PatientModel(id: Uuid().v4()),
        );
    }

    notifyListeners();
  }
}

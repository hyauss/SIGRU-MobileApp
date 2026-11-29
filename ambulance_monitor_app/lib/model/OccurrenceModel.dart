import 'package:ambulance_monitor_app/model/PatientModel.dart';

enum OccurrenceType {
  // ignore: constant_identifier_names
  NEW,
  // ignore: constant_identifier_names
  ONGOING,
  // ignore: constant_identifier_names
  CANCELLED,
}

enum ConclusionType {
  hospitalVagaZero("Transporte imediato"),
  hospitalVagaNormal("Transporte imediato"),
  inPlace("Tratamento no local");

  final String label;

  const ConclusionType(this.label);
}

class CancelamentoModel {
  final String motivo;
  final String descricao;

  CancelamentoModel({
    required this.motivo,
    required this.descricao,
  });

  factory CancelamentoModel.fromJson(Map<String, dynamic> json) {
    return CancelamentoModel(
      motivo: json['motivo']?.toString() ?? '',
      descricao: json['descricao']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'motivo': motivo,
      'descricao': descricao,
    };
  }
}

class OccurrenceModel {
  final String id;
  final OccurrenceType occurrenceType;
  final DateTime timeOfOccurrence;
  final String address;
  final String emergencyMotive;
  final String emergencyNature;
  final String observations;
  final bool forteValenciaSocial;
  final bool etiologiaPotencialmenteGrave;
  final bool semiologiaPotencialmenteGrave;
  final String? status;
  final CancelamentoModel? cancelamento;
  List<PatientModel> victims;
  ConclusionType? conclusionType;
  String? hospital;
  String? hospitalLocation;
  int? quantidadeVitimas;
  final String municipio;
  final String bairro;
  final String logradouro;
  final String numero;
  final String referenciaLocal;
  final String avenidaProxima;
  final String referenciaAvenida;
  final String classificacaoRisco;

  // Dados do paciente coletados pelo TARM
  final String falaDoPaciente;
  final String consegueFalar;
  final String mexeOsBracos;
  final String mexeAsPernas;
  final String respiracaoPaciente;
  final String estaComFaltaDeAr;
  final String corPeleNormal;
  final String peleQuenteOuFria;
  final String estaSangrando;
  final String quantoOndeSangrando;
  final String queixasAdicionais;

  // Perguntas específicas da triagem TARM
  final Map<String, dynamic> respostasEspecificas;

  bool get isCancelled =>
      occurrenceType == OccurrenceType.CANCELLED ||
      (status != null && status!.toUpperCase() == 'CANCELADA') ||
      cancelamento != null;

  int get numberOfVictims => victims.length;

  bool get tem3S =>
    forteValenciaSocial ||
    etiologiaPotencialmenteGrave ||
    semiologiaPotencialmenteGrave;

  OccurrenceModel({
    required this.id,
    required this.occurrenceType,
    required this.timeOfOccurrence,
    required this.address,
    required this.victims,
    required this.emergencyMotive,
    required this.emergencyNature,
    this.observations = '',
    this.municipio = '',
    this.bairro = '',
    this.logradouro = '',
    this.numero = '',
    this.referenciaLocal = '',
    this.avenidaProxima = '',
    this.referenciaAvenida = '',
    this.forteValenciaSocial = false,
    this.etiologiaPotencialmenteGrave = false,
    this.semiologiaPotencialmenteGrave = false,
    this.status,
    this.cancelamento,
    this.conclusionType,
    this.hospital,
    this.hospitalLocation,
    this.quantidadeVitimas,
    required this.classificacaoRisco,
    this.falaDoPaciente = '',
    this.consegueFalar = '',
    this.mexeOsBracos = '',
    this.mexeAsPernas = '',
    this.respiracaoPaciente = '',
    this.estaComFaltaDeAr = '',
    this.corPeleNormal = '',
    this.peleQuenteOuFria = '',
    this.estaSangrando = '',
    this.quantoOndeSangrando = '',
    this.queixasAdicionais = '',
    this.respostasEspecificas = const {},
  });

  factory OccurrenceModel.fromJson(Map<String, dynamic> json) {
    final atendimentoMovel =
        json['atendimentoMovel'] is Map ? json['atendimentoMovel'] as Map : null;
    final rawConclusion =
        json['conclusionType'] ?? atendimentoMovel?['conclusionType'];
    final rawHospital = json['hospital'] ?? atendimentoMovel?['hospital'];
    final rawHospitalLocation =
        json['hospitalLocation'] ?? atendimentoMovel?['hospitalLocation'];
    final rawOccurrenceType = json['occurrenceType'];
    final rawTime = json['timeOfOccurrence'];
    final rawVictims = json['victims'] ?? atendimentoMovel?['victims'];
    final rawStatus = json['status'];
    final rawCancelamento = json['cancelamento'];
    final triagemTarm = json['triagemTarm'] is Map ? json['triagemTarm'] as Map : null;
    final localizacao = json['localizacao'] is Map
        ? json['localizacao'] as Map
        : null;

    CancelamentoModel? cancelamento;
    if (rawCancelamento is Map<String, dynamic>) {
      cancelamento = CancelamentoModel.fromJson(rawCancelamento);
    } else if (rawCancelamento is Map) {
      cancelamento =
          CancelamentoModel.fromJson(Map<String, dynamic>.from(rawCancelamento));
    }

    OccurrenceType parsedType = OccurrenceType.ONGOING;
    if (rawOccurrenceType != null) {
      final str = rawOccurrenceType.toString().trim().toUpperCase();
      if (str == 'NEW') {
        parsedType = OccurrenceType.NEW;
      } else if (str == 'CANCELLED' || str == 'CANCELADA') {
        parsedType = OccurrenceType.CANCELLED;
      } else {
        parsedType = OccurrenceType.values.asNameMap()[rawOccurrenceType.toString()] ??
            OccurrenceType.ONGOING;
      }
    }
    if (rawStatus != null && rawStatus.toString().trim().toUpperCase() == 'CANCELADA') {
      parsedType = OccurrenceType.CANCELLED;
    }
    if (cancelamento != null) {
      parsedType = OccurrenceType.CANCELLED;
    }

    ConclusionType? parsedConclusion;
    if (rawConclusion != null && rawConclusion.toString().trim().isNotEmpty) {
      final str = rawConclusion.toString().trim();
      parsedConclusion = ConclusionType.values.asNameMap()[str];
      if (parsedConclusion == null) {
        final lower = str.toLowerCase();
        if (lower.contains('vaga zero') || lower.contains('vagazero')) {
          parsedConclusion = ConclusionType.hospitalVagaZero;
        } else if (lower.contains('vaga normal') || lower.contains('vaganormal') || lower.contains('transporte')) {
          parsedConclusion = ConclusionType.hospitalVagaNormal;
        } else if (lower.contains('local') || lower.contains('inplace')) {
          parsedConclusion = ConclusionType.inPlace;
        }
      }
    }

    return OccurrenceModel(
      id: json['id']?.toString() ?? '',
      status: rawStatus?.toString(),
      cancelamento: cancelamento,
      occurrenceType: parsedType,
      timeOfOccurrence: rawTime != null
          ? (DateTime.tryParse(rawTime.toString()) ?? DateTime.now())
          : DateTime.now(),
      address: json['address']?.toString() ?? '',
      emergencyMotive: json['emergencyMotive']?.toString() ?? '',
      emergencyNature: json['emergencyNature']?.toString() ?? '',
      observations: json['observations']?.toString() ?? '',
      victims: rawVictims is List
          ? rawVictims
              .whereType<Map>()
              .map((victim) => PatientModel.fromJson(
                  Map<String, dynamic>.from(victim)))
              .toList()
          : [],
      conclusionType: parsedConclusion,
      hospital: (rawHospital != null &&
              rawHospital.toString().trim().isNotEmpty)
          ? rawHospital.toString()
          : null,
      hospitalLocation: (rawHospitalLocation != null &&
              rawHospitalLocation.toString().trim().isNotEmpty)
          ? rawHospitalLocation.toString()
          : null,
      quantidadeVitimas: int.tryParse(
          json['triagemTarm']?['quantidadeVitimas']?.toString() ?? '',
      ),
      forteValenciaSocial:
          triagemTarm?['forteValenciaSocial'] == true,
      etiologiaPotencialmenteGrave:
          triagemTarm?['etiologiaPotencialmenteGrave'] == true,
      semiologiaPotencialmenteGrave:
          triagemTarm?['semiologiaPotencialmenteGrave'] == true,
      municipio: localizacao?['municipio']?.toString() ?? '',
      bairro: localizacao?['bairro']?.toString() ?? '',
      logradouro: localizacao?['logradouro']?.toString() ?? '',
      numero: localizacao?['numero']?.toString() ?? '',
      referenciaLocal: localizacao?['referenciaLocal']?.toString() ?? '',
      avenidaProxima: localizacao?['avenidaProxima']?.toString() ?? '',
      referenciaAvenida: localizacao?['referenciaAvenida']?.toString() ?? '',
      classificacaoRisco:
          json['regulacaoMedica']?['classificacaoRisco']?.toString() ?? '',
      falaDoPaciente: triagemTarm?['falaDoPaciente']?.toString() ?? '',
      consegueFalar: triagemTarm?['consegueFalar']?.toString() ?? '',
      mexeOsBracos: triagemTarm?['mexeOsBracos']?.toString() ?? '',
      mexeAsPernas: triagemTarm?['mexeAsPernas']?.toString() ?? '',
      respiracaoPaciente: triagemTarm?['respiracaoPaciente']?.toString() ?? '',
      estaComFaltaDeAr: triagemTarm?['estaComFaltaDeAr']?.toString() ?? '',
      corPeleNormal: triagemTarm?['corPeleNormal']?.toString() ?? '',
      peleQuenteOuFria: triagemTarm?['peleQuenteOuFria']?.toString() ?? '',
      estaSangrando: triagemTarm?['estaSangrando']?.toString() ?? '',
      quantoOndeSangrando: triagemTarm?['quantoOndeSangrando']?.toString() ?? '',
      queixasAdicionais: triagemTarm?['queixasAdicionais']?.toString() ?? '',
      respostasEspecificas: triagemTarm?['respostasEspecificas'] is Map
          ? Map<String, dynamic>.from(
              triagemTarm!['respostasEspecificas'] as Map,
            )
          : <String, dynamic>{},
    );
  }
}

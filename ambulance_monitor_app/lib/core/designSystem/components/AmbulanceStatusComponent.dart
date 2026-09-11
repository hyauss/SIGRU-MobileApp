import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AmbulanceStatusComponent extends StatefulWidget {
  const AmbulanceStatusComponent({super.key});

  @override
  State<AmbulanceStatusComponent> createState() =>
      _AmbulanceStatusComponentState();
}

class _AmbulanceStatusComponentState extends State<AmbulanceStatusComponent> {
  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    final disponivel = ambulanceVM.getAvailability();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Status da ambulância",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Padding(padding: const EdgeInsets.only(bottom: 8)),
          Text(
            switch (disponivel) {
              AmbulanceStatus.available => "Disponível",
              AmbulanceStatus.notAvailable => "Indisponível",
              AmbulanceStatus.inRoute => "Em deslocamento até emergência",
              AmbulanceStatus.triage => "Realizando triagem",
              AmbulanceStatus.awaitingMedicalReguladtor =>
                "Aguardando instruções do Médico Regulador",
              AmbulanceStatus.localTreatment =>
                "Realizando tratamento no Local",
              AmbulanceStatus.inHospitalRoute =>
                "Em deslocamento até o hospital",
              AmbulanceStatus.awaitinHospitalBed =>
                "Aguardando vaga no hospital",
              AmbulanceStatus.caseHandover =>
                "Realizando passagem do caso",
              AmbulanceStatus.replenishingMaterials =>
                "Reabastecendo materiais",
            },
            style: TextStyle(
              color: switch (disponivel) {
                AmbulanceStatus.available => const Color(0xFF3C6C1E),
                AmbulanceStatus.notAvailable => Colors.red,
                AmbulanceStatus.inRoute => const Color(0xFF356ABE),
                AmbulanceStatus.triage => const Color(0xFF9E35BE),
                AmbulanceStatus.awaitingMedicalReguladtor => const Color(
                  0xFFBE8E35,
                ),
                AmbulanceStatus.localTreatment => const Color(0xFF9E35BE),
                AmbulanceStatus.inHospitalRoute => const Color(0xFF356ABE),
                AmbulanceStatus.awaitinHospitalBed => const Color(0xFFBE8E35),
                AmbulanceStatus.caseHandover => const Color(0xFF9E35BE),
                AmbulanceStatus.replenishingMaterials => const Color(
                  0xFFC7218D,
                ),
              },
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:ambulance_monitor_app/model/AmbulanceModel.dart';
import 'package:ambulance_monitor_app/view/components/ButtomThreeComponent.dart';
import 'package:ambulance_monitor_app/viewModel/AmbulanceViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DoesHospitalHaveBedView extends StatelessWidget {
  const DoesHospitalHaveBedView({super.key});

  @override
  Widget build(BuildContext context) {
    final ambulanceVM = context.watch<AmbulanceViewModel>();
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFBDD4FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              "HOSPITAL POSSUI VAGA?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: const Color(0xFFBDD4FE)),
            child: Column(
              children: [
                ButtomThreeComponent(
                  text: "Sim",
                  backgroundColor: const Color(0xFF2D418C),
                  foregroundColor: Colors.white,
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushReplacementNamed('/CaseHandoverView');
                    ambulanceVM.setAvailability(AmbulanceStatus.caseHandover);
                  },
                ),
                SizedBox(height: 23,),
                ButtomThreeComponent(
                  text: "Não",
                  backgroundColor: const Color(0xFF2D418C),
                  foregroundColor: Colors.white,
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushReplacementNamed('/AwaitingHospitalBedView');
                    ambulanceVM.setAvailability(AmbulanceStatus.awaitinHospitalBed);
                  },
                ),
                SizedBox(height: 23,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

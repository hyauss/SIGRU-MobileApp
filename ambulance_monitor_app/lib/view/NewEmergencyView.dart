
import 'package:flutter/material.dart';

class NewEmergencyView extends StatelessWidget {
  const NewEmergencyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:  MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        )
      ),
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
          ),
          child: const Text("NOVA EMERGÊNCIA RECEBIDA",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          ),
        ),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Horário da ocorrência",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("XX:XX"),

              SizedBox(height: 12),

              Text("Endereço",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("ipsum lorem"),

              SizedBox(height: 12),

              Text("Número de vitímas",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("XX"),

              SizedBox(height: 12),

              Text("Motivo da emergência",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("ipsum lorem"),

              SizedBox(height: 12),

              Text("Natureza da emergência",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("ipsum lorem"),

              SizedBox(height: 12),

              Text("Observações",
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),

              Text("ipsum lorem"),

              SizedBox(height: 12),

              Padding(padding: const EdgeInsets.all(20),
              child: Column(children: [

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: GestureDetector(
                    onLongPress: (){
                      print("asdsad");
                    },
                    child: ElevatedButton(
                      onPressed: (){
                        print("asdsa");
                      },
                      child: const Text("Inicar atendimento",
                      style: TextStyle(fontSize: 16)
                      )
                      ),
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  // child: GestureDetector(
                  //   onLongPress: (){
                    
                  //   },
                    child: 
                    ElevatedButton(
                      onPressed: (){
                        print("asdsa");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Informar impossibilidade",
                      style: TextStyle(fontSize: 16)
                      )
                      ),
                  ),
                // )
              ],),
              ),
            ],
          ),
        ))
      ],
    ));
  }
}
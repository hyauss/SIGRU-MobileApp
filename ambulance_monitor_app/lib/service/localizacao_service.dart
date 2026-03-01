import 'package:geolocator/geolocator.dart';

Future<Position> retornaPosition() async {
  Position posicao = await Geolocator.getCurrentPosition();
  return posicao;
}

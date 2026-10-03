import 'package:ambulance_monitor_app/model/UserModel.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class TokenService {
  UserModel fromToken(String token) {
    final decoded = JwtDecoder.decode(token);

    return UserModel(
      id: decoded['id'],
      cpf: decoded['sub'],
    );
  }

  String ambulanceTokenfromToken(String token) {
    final decoded = JwtDecoder.decode(token);
    return decoded['ambulancePlate'];
  }

  bool isExpired(String token) {
    return JwtDecoder.isExpired(token);
  }
}

import 'package:ambulance_monitor_app/core/SecureStorage.dart';
import 'package:ambulance_monitor_app/model/LoginResponseModel.dart';
import 'package:ambulance_monitor_app/model/UserModel.dart';
import 'package:ambulance_monitor_app/service/LoginService.dart';
import 'package:ambulance_monitor_app/service/TokenService.dart';
import 'package:flutter/foundation.dart';

class AuthViewModel extends ChangeNotifier {
  final LoginService _loginService;
  final TokenService _tokenService;

  bool isLoading = false;
  String? error;
  LoginResponseModel? loginResponse;
  UserModel? user;

  AuthViewModel(this._loginService, this._tokenService);

  Future<void> login(String cpf, String senha, String placa) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await _loginService.login(cpf,senha, placa);

      loginResponse = response;

      // 🔐 salva o token com segurança
      await SecureStorage.saveToken(response.token);
      await loadUserFromStorage();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserFromStorage() async {
    final token = await SecureStorage.getToken();
    if (token != null && !_tokenService.isExpired(token)) {
      user = _tokenService.fromToken(token);
      notifyListeners();
    }
  }

  String get id => user?.id ?? "";
  String get cpf => user?.cpf ?? '';
  
  /// 🔍 usado no app start / splash
  Future<bool> isLoggedIn() async {
    final token = await SecureStorage.getToken();
    return token != null;
  }

  /// 🚪 logout
  Future<void> logout() async {
    await SecureStorage.deleteToken();
    user = null;
    loginResponse = null;
    notifyListeners();
  }
}

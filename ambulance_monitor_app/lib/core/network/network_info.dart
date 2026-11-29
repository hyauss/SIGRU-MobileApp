import 'dart:async';
import 'dart:io' show InternetAddress;
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Monitor de conectividade de rede com verificação real de ping
class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  /// Stream que emite quando há transições no status de conectividade
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged;

  /// Verifica se o dispositivo está conectado a uma rede e consegue resolver DNS/acessar a internet
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    if (results.contains(ConnectivityResult.none) || results.isEmpty) {
      return false;
    }

    // No navegador Web (Chrome), APIs de socket nativo (dart:io) não são suportadas
    // e o próprio navegador gerencia a conectividade.
    if (kIsWeb) {
      return true;
    }

    // Checagem de handshake real no Mobile/Desktop
    try {
      final lookup = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 3));
      return lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}

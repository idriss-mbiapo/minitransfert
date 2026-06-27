import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConstants {
  static String get baseUrl {
    if (kIsWeb) {
      // Pour le web, on utilise localhost car le navigateur tourne sur la même machine que le backend.
      return "http://localhost:8080/api";
    } else {
      // Pour l'émulateur Android, 10.0.2.2 est l'alias pour le localhost de la machine hôte.
      return "http://10.0.2.2:8080/api";
    }
  }

  static const String register = "/auth/register";

  static const String login = "/auth/login";

  static const String balance = "/wallet/balance";

  static const String transfer = "/transfers";

  static const String history = "/transfers/history";
}
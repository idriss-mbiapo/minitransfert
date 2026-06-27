import 'package:dio/dio.dart';

import '../config/api_constants.dart';
import '../models/login_response.dart';
import 'api_service.dart';

class AuthService {

  final ApiService _apiService =
      ApiService();

  /*
   * INSCRIPTION
   */
  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {

    try {

      await _apiService.dio.post(
        ApiConstants.register,
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

    } on DioException catch (e) {
      // Si le backend a envoyé un message d'erreur spécifique, on le propage.
      // Sinon, on utilise un message par défaut.
      final errorMessage = e.response?.data?['message'] as String? ?? "Une erreur inconnue est survenue lors de l'inscription.";
      // On relance l'exception pour que le Provider puisse la traiter.
      // On utilise une exception personnalisée ou simplement le message.
      throw Exception(errorMessage);
    }
  }

  /*
   * CONNEXION
   */
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {

    try {

      final response =
          await _apiService.dio.post(
        ApiConstants.login,
        data: {
          "email": email,
          "password": password,
        },
      );

      return LoginResponse.fromJson(
        response.data,
      );

    } on DioException catch (e) {
      // Même logique pour la connexion
      final errorMessage = e.response?.data?['message'] as String? ?? "Email ou mot de passe incorrect.";
      throw Exception(errorMessage);
    }
  }
}
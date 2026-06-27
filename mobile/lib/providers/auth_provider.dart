import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../utils/token_storage.dart';

class AuthProvider extends ChangeNotifier {

  final AuthService _authService =
      AuthService();

  bool isLoading = false;

  String? errorMessage;

  bool isAuthenticated = false;

  String? userEmail;

  /*
   * INSCRIPTION
   */
  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {

    try {

      isLoading = true;
      notifyListeners();

      await _authService.register(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );

      return true;

    } on Exception catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');

      return false;

    } finally {

      isLoading = false;
      notifyListeners();
    }
  }

  /*
   * CONNEXION
   */
  Future<bool> login({
    required String email,
    required String password,
  }) async {

    try {

      isLoading = true;
      notifyListeners();

      final response =
          await _authService.login(
        email: email,
        password: password,
      );

      await TokenStorage.saveToken(
        response.token,
      );

      isAuthenticated = true;
      // On stocke l'email de l'utilisateur connecté
      userEmail = email;

      return true;

    } on Exception catch (e) {

      errorMessage = e.toString().replaceFirst('Exception: ', '');

      return false;

    } finally {

      isLoading = false;
      notifyListeners();
    }
  }

  /*
   * DECONNEXION
   */
  Future<void> logout() async {

    await TokenStorage.clearToken();

    isAuthenticated = false;
    userEmail = null;

    notifyListeners();
  }
}
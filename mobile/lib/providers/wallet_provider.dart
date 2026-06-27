import 'package:flutter/material.dart';
import '../services/wallet_service.dart';

class WalletProvider extends ChangeNotifier {

  final WalletService _walletService =
      WalletService();

  bool isLoading = false;

  String? errorMessage;

  int balance = 0;

  Future<void> loadBalance() async {

    try {

      isLoading = true;

      notifyListeners();

      final response =
          await _walletService
              .getBalance();

      balance = response.balance;

    } on Exception catch (e) {

      errorMessage = e.toString().replaceFirst('Exception: ', '');

    } finally {

      isLoading = false;

      notifyListeners();
    }
  }
}
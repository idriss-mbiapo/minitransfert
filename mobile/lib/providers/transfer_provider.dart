import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/transfer_service.dart';

class TransferProvider
    extends ChangeNotifier {

  final TransferService
      _transferService =
      TransferService();

  bool isLoading = false;

  String? errorMessage;

  List<TransactionModel>
      transactions = [];

  /*
   * TRANSFERER
   */
  Future<bool> transfer({
    required String receiverEmail,
    required int amount,
  }) async {

    try {

      isLoading = true;

      notifyListeners();

      await _transferService.transfer(
        receiverEmail: receiverEmail,
        amount: amount,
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
   * HISTORIQUE
   */
  Future<void> loadHistory()
  async {

    try {

      isLoading = true;

      notifyListeners();

      transactions =
          await _transferService
              .getHistory();

    } on Exception catch (e) {

      errorMessage = e.toString().replaceFirst('Exception: ', '');

    } finally {

      isLoading = false;

      notifyListeners();
    }
  }
}
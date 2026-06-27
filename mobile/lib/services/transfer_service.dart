import 'package:dio/dio.dart';

import '../config/api_constants.dart';
import '../models/transaction_model.dart';
import 'api_service.dart';

class TransferService {

  final ApiService _apiService =
      ApiService();

  /*
   * EFFECTUER TRANSFERT
   */
  Future<void> transfer({
    required String receiverEmail,
    required int amount,
  }) async {

    try {

      await _apiService.dio.post(
        ApiConstants.transfer,
        data: {
          "receiverEmail": receiverEmail,
          "amount": amount,
        },
      );

    } on DioException catch (e) {

      throw Exception(
        e.response?.data["message"] ??
        "Erreur lors du transfert"
      );
    }
  }

  /*
   * HISTORIQUE
   */
  Future<List<TransactionModel>>
      getHistory() async {

    try {

      final response =
          await _apiService.dio.get(
        ApiConstants.history,
      );

      // Nous devons extraire la liste de la clé "transactions".
      final List<dynamic> transactionList = response.data['transactions'];

      // Ensuite, nous mappons cette liste à nos modèles TransactionModel.
      return transactionList.map((json) => TransactionModel.fromJson(json)).toList();

    } on DioException catch (e) {

      throw Exception(
        e.response?.data["message"] ??
        "Impossible de charger l'historique"
      );
    }
  }
}
import 'package:dio/dio.dart';

import '../config/api_constants.dart';
import '../models/balance_response.dart';
import 'api_service.dart';

class WalletService {

  final ApiService _apiService =
      ApiService();

  Future<BalanceResponse>
      getBalance() async {

    try {

      final response =
          await _apiService.dio.get(
        ApiConstants.balance,
      );

      return BalanceResponse.fromJson(
        response.data,
      );

    } on DioException catch (e) {

      throw Exception(
        e.response?.data["message"] ??
        "Impossible de récupérer le solde"
      );
    }
  }
}
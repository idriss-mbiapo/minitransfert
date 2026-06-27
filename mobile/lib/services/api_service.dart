import 'package:dio/dio.dart';

import '../config/api_constants.dart';
import '../utils/token_storage.dart';

class ApiService {

  late Dio dio;

  ApiService() {

    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout:
            const Duration(seconds: 10),
        receiveTimeout:
            const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest:
            (options, handler) async {

          String? token =
              await TokenStorage.getToken();

          if (token != null) {
            options.headers["Authorization"] =
                "Bearer $token";
          }

          handler.next(options);
        },
      ),
    );
  }
}
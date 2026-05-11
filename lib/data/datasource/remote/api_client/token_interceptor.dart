import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:flutter/foundation.dart';

class TokenInterceptor extends Interceptor {
  final SecureTokenManager tokenManager;

  TokenInterceptor({required this.tokenManager});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await tokenManager.getValue();

    if (kDebugMode) {
      print('Token from storage: ${token?.token}');
      print('Token type: ${token?.type}');
      print('Bearer Token: ${token?.bearerToken}');
    }

    if (token != null && token.isAuthenticated) {
      options.headers['Authorization'] = token.bearerToken;
      if (kDebugMode) {
        print('Authorization header set: ${token.bearerToken}');
      }
    } else {
      if (kDebugMode) {
        print('No token found or token not authenticated');
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}

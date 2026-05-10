import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';

class TokenInterceptor extends Interceptor {
  final SecureTokenManager tokenManager;

  TokenInterceptor({required this.tokenManager});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await tokenManager.getValue();

    if (token?.accessToken != null && token!.accessToken!.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${token.accessToken}';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}

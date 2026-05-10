import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_client/api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_client/token_interceptor.dart';

class EzyCourseApiClient extends ApiClient {
  final SecureTokenManager secureTokenManager;

  EzyCourseApiClient({required this.secureTokenManager});

  @override
  String get baseUrl => 'https://ezyappteam.ezycourse.com/api/app/';

  @override
  void configureInterceptors(Dio dio) {
    dio.interceptors.add(TokenInterceptor(tokenManager: secureTokenManager));
  }
}

import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/remote/api_client/ezycourse_api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_service/auth_api_service/auth_api_service.dart';
import 'package:ezycourse/data/dtos/login/login_response_dto.dart';
import 'package:flutter/foundation.dart';

class AuthApiServiceImpl implements AuthApiService {
  final EzyCourseApiClient _ezyCourseApiClient;

  AuthApiServiceImpl(this._ezyCourseApiClient);

  @override
  Future<LoginResponseDto> login({
    required String email,
    required String password,
  }) async {
    final data = await _ezyCourseApiClient.post<Map<String, dynamic>>(
      'student/auth/login',
      data: FormData.fromMap({'email': email, 'password': password}),
    );

    if (kDebugMode) {
      print('Login Response: $data');
    }

    return LoginResponseDto.fromJson(data);
  }

  @override
  Future<void> logout() async {
    await _ezyCourseApiClient.post<dynamic>('student/auth/logout');
  }
}

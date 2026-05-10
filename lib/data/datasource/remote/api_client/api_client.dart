import 'package:dio/dio.dart';
import 'package:ezycourse/core/exceptions/network_exception.dart';
import 'package:flutter/foundation.dart';

abstract class ApiClient {
  String get baseUrl;

  void configureInterceptors(Dio dio) {}

  Dio? _dioInstance;
  Dio get _dio => _dioInstance ??= _buildDio();

  Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    configureInterceptors(dio);
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: false,
          responseHeader: false,
        ),
      );
    }
    return dio;
  }

  Future<T> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get<T>(
        endpoint,
        queryParameters: queryParameters,
        options: _options(headers),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      throw _toNetworkException(e);
    }
  }

  Future<T> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: _options(headers),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      throw _toNetworkException(e);
    }
  }

  Future<T> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: _options(headers),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      throw _toNetworkException(e);
    }
  }

  Future<T> patch<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.patch<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: _options(headers),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      throw _toNetworkException(e);
    }
  }

  Future<T> delete<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: _options(headers),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      throw _toNetworkException(e);
    }
  }

  Options? _options(Map<String, dynamic>? headers) =>
      headers != null ? Options(headers: headers) : null;

  T _unwrap<T>(Response<T> response) {
    if (response.data == null) {
      throw NetworkException(
        message: 'Empty response body',
        statusCode: response.statusCode,
      );
    }
    return response.data as T;
  }

  NetworkException _toNetworkException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          message: 'Connection timed out. Please try again.',
        );
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        final message = data is Map
            ? (data['message'] ??
                  data['error'] ??
                  data['title'] ??
                  'Unknown error')
            : e.message ?? 'Unknown error';
        return NetworkException(
          message: message.toString(),
          statusCode: e.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return const NetworkException(message: 'Request was cancelled.');
      case DioExceptionType.connectionError:
        return const NetworkException(
          message: 'No internet connection. Please check your network.',
        );
      default:
        return NetworkException(
          message: e.message ?? 'Unknown network error',
          statusCode: e.response?.statusCode,
        );
    }
  }
}

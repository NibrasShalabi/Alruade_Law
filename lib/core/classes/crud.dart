import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class Crud {
  static const String baseUrl = 'http://127.0.0.1:8000/api/send-email';
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 13000;

  static Dio createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(milliseconds: connectTimeout),
      receiveTimeout: const Duration(milliseconds: receiveTimeout),
      contentType: 'application/json',
      headers: {'Accept': 'application/json'},
    ));

    dio.interceptors.addAll([
      LoggerInterceptor(),
      AuthInterceptor(),
      ErrorInterceptor(),
    ]);

    return dio;
  }
}

class LoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('🌍 [${options.method}] ${options.uri}');
      print('📤 Headers: ${options.headers}');
      print('📦 Body: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(response, ResponseInterceptorHandler handler) async {
    if (kDebugMode) {
      print('🎉 [${response.statusCode}] ${response.requestOptions.uri}');
      print('📥 Response: ${response.data}');
    }
    super.onResponse(response, handler);
  }
}

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    // يمكنك إضافة التوكن هنا إذا لزم الأمر
    // final token = await SecureStorage.getToken();
    // options.headers['Authorization'] = 'Bearer $token';
    super.onRequest(options, handler);
  }
}

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('🔥 Error: ${err.message}');
      print('🚨 Type: ${err.type}');
      print('🛑 Response: ${err.response?.data}');
    }
    super.onError(err, handler);
  }
}
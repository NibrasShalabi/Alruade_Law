import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ApiService extends GetxService {
  late dio.Dio _dio;

  Future<ApiService> init() async {
    _initializeDio();
    return this;
  }

  void _initializeDio() {
    _dio = dio.Dio(dio.BaseOptions(
      baseUrl: 'https://sendemailapi-production.up.railway.app/api/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
      headers: {'Content-Type': 'application/json'},
    ));

    _dio.interceptors.add(dio.InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          print('🌍 Request: ${options.method} ${options.uri}');
          print('📦 Body: ${options.data}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          print('🎉 Response: ${response.statusCode} ${response.data}');
        }
        return handler.next(response);
      },
      onError: (error, handler) {
        if (kDebugMode) {
          print('🔥 Error: ${error.message}');
        }
        return handler.next(error);
      },
    ));
  }

  Future<dio.Response> sendEmail(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        'send-email', // عنوان النهاية يصبح http://127.0.0.1:8000/api/send-email
        data: data,
      );
      return response;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dio.DioException error) {
    switch (error.type) {
      case dio.DioExceptionType.connectionTimeout:
        return 'انتهت مهلة الاتصال بالخادم';
      case dio.DioExceptionType.sendTimeout:
        return 'مهلة إرسال الطلب انتهت';
      case dio.DioExceptionType.receiveTimeout:
        return 'مهلة استقبال الرد انتهت';
      case dio.DioExceptionType.badResponse:
        return _handleStatusCode(error.response?.statusCode);
      default:
        return 'فشل في الاتصال بالخادم';
    }
  }

  String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'طلب غير صحيح';
      case 401:
        return 'غير مصرح بالوصول';
      case 404:
        return 'الصفحة غير موجودة';
      case 500:
        return 'خطأ داخلي في الخادم';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}

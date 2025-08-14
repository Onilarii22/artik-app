import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'services/api_service.dart';
import 'interceptors/request_interceptor.dart';

class ApiClient {
  ApiService? _api;

  Dio? _dio;

  ApiService appService() => _api!;

  static final ApiClient _apiClient = ApiClient._internal();

  factory ApiClient() => _apiClient;

  ApiClient._internal() {
    _dio ??= Dio();

    _dio?.interceptors.add(RequestInterceptor());

    /* if (kDebugMode) {
      _dio?.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      );
    }
    */

    _api ??= ApiService(_dio!);
  }
}

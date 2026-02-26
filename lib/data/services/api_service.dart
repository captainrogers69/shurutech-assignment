import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/data/manager/api_interceptor.dart';
import '/data/manager/log_interceptor.dart';
import '../manager/api_endpoints.dart';
import '../manager/api_methods.dart';

final apiServiceProvider = Provider<_ApiService>((ref) {
  return _ApiService(baseUrl: ApiEndpoints.baseUrl, ref: ref);
});

class _ApiService {
  _ApiService({required String baseUrl, required Ref ref}) {
    final baseOptions = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(minutes: 2),
      sendTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      headers: const {
        'Accept': 'application/json',
        HttpHeaders.contentTypeHeader: 'application/json',
      },
    );

    _dio = Dio(baseOptions);
    _dio.interceptors.add(ref.read(apiInterceptorProvider));
    if (kDebugMode) {
      _dio.interceptors.add(ref.read(apiLogInterceptorProvider));
    }
  }

  late Dio _dio;
  // Dio get dio => _dio;

  Future<Response> apicall(
      {FormData? formdata,
      required String endPoint,
      ApiMethod method = ApiMethod.post,
      Map<String, dynamic>? headers,
      Map<String, dynamic>? params}) {
    try {
      Map<String, dynamic> dioHeaders = {};
      if (headers != null) {
        dioHeaders.addAll(headers);
      }

      return _dio.request(
        endPoint,
        data: formdata ?? params,
        queryParameters: params,
        options: Options(
          headers: dioHeaders,
          method: method.value,
        ),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> sendGraphQlRequest(
      {required String query,
      Map<String, dynamic>? variables,
      String? operationName,
      String? endPoint}) {
    try {
      return _dio.post('graphql', data: {
        "query": query,
        if (variables != null && variables.isNotEmpty) "variables": variables,
        if (operationName?.isNotEmpty ?? false) "operationName": operationName
      });
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception("Connection timeout. Please try again.");

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        return Exception(
          "Server error [$statusCode]: ${error.response?.data}",
        );

      case DioExceptionType.cancel:
        return Exception("Request was cancelled.");

      case DioExceptionType.connectionError:
        return Exception("No internet connection.");

      case DioExceptionType.unknown:
      default:
        return Exception("Unexpected error occurred.");
    }
  }
}

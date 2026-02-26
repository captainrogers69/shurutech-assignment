import 'dart:async';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/data/services/api_service.dart';
import '/data/services/secure_storage_service.dart';
import 'api_methods.dart';

class AuthExpiredException implements Exception {
  final String message;
  AuthExpiredException([this.message = "Authentication expired"]);

  @override
  String toString() => message;
}

final apiInterceptorProvider = Provider<_ApiInterceptor>((ref) {
  return _ApiInterceptor(ref);
});

class _ApiInterceptor extends Interceptor {
  final Ref _ref;

  _ApiInterceptor(this._ref);

  bool _isRefreshing = false;
  Completer<void>? _refreshCompleter;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // final connected = await isConnected();

    /* if (!connected) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: "No internet connection",
        ),
      );
    } */

    final accessToken =
        await _ref.read(localStorageServiceProvider).fetch(Keys.accessToken);

    if (accessToken.isNotEmpty) {
      options.headers['Authorization'] = accessToken;
    }
    handler.next(options);
  }

  /// ------------------------------
  /// ERROR
  /// ------------------------------
  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;

    /// Only handle 401 for refresh
    if (statusCode == 401) {
      try {
        final response = await _handle401(err);
        return handler.resolve(response);
      } catch (e) {
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: AuthExpiredException(),
            type: DioExceptionType.badResponse,
          ),
        );
      }
    }

    /// Forward other errors
    handler.next(err);
  }

  /// ------------------------------
  /// HANDLE 401
  /// ------------------------------
  Future<Response<dynamic>> _handle401(DioException err) async {
    if (_isRefreshing) {
      await _refreshCompleter?.future;
      return _retry(err.requestOptions);
    }

    _isRefreshing = true;
    _refreshCompleter = Completer<void>();

    try {
      final refreshResult = await _refreshToken();

      if (!refreshResult.isSuccess) {
        _refreshCompleter?.completeError(AuthExpiredException());
        throw AuthExpiredException();
      }

      /// Save tokens externally
      _ref
          .read(localStorageServiceProvider)
          .save(Keys.refreshToken, refreshResult.refreshAccessToken);
      _ref
          .read(localStorageServiceProvider)
          .save(Keys.accessToken, refreshResult.accessToken);

      _refreshCompleter?.complete();
      return _retry(err.requestOptions);
    } catch (e) {
      _refreshCompleter?.completeError(AuthExpiredException());
      rethrow;
    } finally {
      _isRefreshing = false;
    }
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    //TODO: refresh headers here -> headers = [...requestOptions.headers];
    return _ref.read(apiServiceProvider).apicall(
          endPoint: requestOptions.path,
          method: ApiMethod.fromValue(requestOptions.method),
          headers: requestOptions.headers,
          formdata: requestOptions.data,
          params: requestOptions.data,
        );
  }

  Future<RefreshTokenModel> _refreshToken() async {
    /// Implement your refresh API logic here
    /// Must return:
    /// - accessToken
    /// - refreshAccessToken
    /// - idToken (optional)
    /// - isSuccess
    return RefreshTokenModel(
      refreshAccessToken: "",
      isSuccess: true,
      accessToken: "",
    );
  }
}

class RefreshTokenModel {
  final String accessToken;
  final String refreshAccessToken;
  final String? idToken;
  final bool isSuccess;

  RefreshTokenModel({
    required this.accessToken,
    required this.refreshAccessToken,
    this.idToken,
    required this.isSuccess,
  });
}

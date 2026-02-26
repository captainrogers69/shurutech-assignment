import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ApiConfiguration {
  // static const Duration timeout = Duration(seconds: 60);
  static const logRequest = true;
  static const logRequestHeader = true;
  static const logRequestBody = true;
  static const logResponseHeader = false;
  static const logResponseBody = true;
  static const logError = true;
}

final apiLogInterceptorProvider = Provider<_ApiLogInterceptor>((ref) {
  return _ApiLogInterceptor();
});

class _ApiLogInterceptor extends Interceptor {
  _ApiLogInterceptor();

  String _cURLRepresentation(RequestOptions options) {
    final components = <String>["curl -i"];

    components.add("-X ${options.method}");

    options.headers.forEach((k, v) {
      if (k.toLowerCase() != "cookie") {
        components.add('-H "$k: $v"');
      }
    });

    if (options.data != null) {
      if (options.data is FormData) {
        final formData = options.data as FormData;
        final fields =
            formData.fields.map((e) => '"${e.key}": "${e.value}"').join(',');
        components.add('-d "{$fields}"');
      } else {
        final jsonData = json.encode(options.data);
        components.add("-d '$jsonData'");
      }
    }

    components.add('"${options.uri}"');

    return components.join(' \\\n\t');
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (ApiConfiguration.logRequest) {
      log("======= REQUEST START =======", name: "Dio");

      log(_cURLRepresentation(options), name: "cURL");

      if (ApiConfiguration.logRequestHeader) {
        log("Headers: ${options.headers}", name: "Dio");
      }

      if (ApiConfiguration.logRequestBody && options.data != null) {
        log("Body: ${options.data}", name: "Dio");
      }

      log("======= REQUEST END =======", name: "Dio");
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log("======= RESPONSE START =======", name: "Dio");

    if (ApiConfiguration.logResponseHeader) {
      log("Headers: ${response.headers}", name: "Dio");
    }

    if (ApiConfiguration.logResponseBody) {
      log("Response: ${response.data}", name: "Dio");
    }

    log("Status Code: ${response.statusCode}", name: "Dio");
    log("======= RESPONSE END =======", name: "Dio");

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (ApiConfiguration.logError) {
      log("======= ERROR START =======", name: "Dio");

      log("URI: ${err.requestOptions.uri}", name: "Dio");
      log("Type: ${err.type}", name: "Dio");
      log("Message: ${err.message}", name: "Dio");

      if (err.response != null) {
        log("Status Code: ${err.response?.statusCode}", name: "Dio");
        log("Error Response: ${err.response?.data}", name: "Dio");
      }

      log("======= ERROR END =======", name: "Dio");
    }

    handler.next(err);
  }
}

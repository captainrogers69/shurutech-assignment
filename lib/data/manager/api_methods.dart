enum ApiMethod {
  delete(value: "DELETE"),
  getr(value: "GET"),
  patch(value: "PATCH"),
  post(value: "POST"),
  put(value: "PUT");

  final String value;
  const ApiMethod({required this.value});

  /// Strict version (throws if not found)
  static ApiMethod fromValue(String method) {
    return ApiMethod.values.firstWhere(
      (e) => e.value.toUpperCase() == method.toUpperCase(),
      orElse: () => throw ArgumentError(
        'Invalid ApiMethod value: $method',
      ),
    );
  }
}


 /* Future<Response> _whichMethod(
      {FormData? formdata,
      required String endPoint,
      required ApiMethod method,
      Map<String, dynamic>? dioHeaders,
      Map<String, dynamic>? params}) async {
    try {
      Response? response;

      Map<String, dynamic> headers = {};
      if (dioHeaders != null) {
        headers.addAll(dioHeaders);
      }

      switch (method) {
        case ApiMethod.post:
          response = await dio.request(
            endPoint,
            options: Options(
              headers: headers,
            ),
            data: formdata ?? params,
          );
          break;
        case ApiMethod.delete:
          response = await dio.delete(
            endPoint,
            data: formdata ?? params,
            options: Options(
              headers: headers,
            ),
          );
          break;
        case ApiMethod.getr:
          response = await dio.get(
            endPoint,
            queryParameters: params,
            options: Options(
              headers: headers,
            ),
          );
          break;
        case ApiMethod.patch:
          response = await dio.patch(
            endPoint,
            data: formdata ?? params,
            options: Options(
              headers: headers,
            ),
          );
          break;
        case ApiMethod.put:
          response = await dio.put(
            endPoint,
            data: formdata ?? params,
            options: Options(
              headers: headers,
            ),
          );
          break;
      }
      return response;
    } catch (e) {
      return;
    }
  } */
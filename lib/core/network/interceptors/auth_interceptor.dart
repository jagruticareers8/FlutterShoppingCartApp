import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {

    options.headers.addAll({
      "Accept": "application/json",
    });

    handler.next(options);
  }
}
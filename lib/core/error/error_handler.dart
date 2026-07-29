import 'package:dio/dio.dart';

import 'exceptions.dart';

class ErrorHandler {
  static Exception handle(Object error) {
    if (error is DioException) {
      return ServerException();
    }

    return Exception();
  }
}
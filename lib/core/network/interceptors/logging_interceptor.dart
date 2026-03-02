import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('┌── REQUEST ──────────────────────────────');
    print('│ ${options.method} ${options.uri}');
    print('│ Headers: ${options.headers}');
    if (options.data != null) {
      print('│ Body: ${options.data}');
    }
    print('└─────────────────────────────────────────');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('┌── RESPONSE ─────────────────────────────');
    print('│ Status: ${response.statusCode}');
    print('│ Data: ${response.data}');
    print('└─────────────────────────────────────────');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('┌── ERROR ────────────────────────────────');
    print('│ Status: ${err.response?.statusCode}');
    print('│ Message: ${err.message}');
    print('│ Data: ${err.response?.data}');
    print('└─────────────────────────────────────────');
    handler.next(err);
  }
}
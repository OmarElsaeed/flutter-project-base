import 'package:dio/dio.dart';

import '../../utils/logger.dart';

/// Logs the request/response/error line in debug builds. Pure observability —
/// it never mutates the request, so it sits last in the interceptor chain.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.debug('--> ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.debug(
      '<-- ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      'xxx ${err.requestOptions.uri} -> ${err.response?.statusCode} ${err.message}',
    );
    handler.next(err);
  }
}

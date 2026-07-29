import 'package:dio/dio.dart';
import '../../utils/app_logger.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    AppLogger.debug('→ ${options.method} ${options.uri}');
    
    if (options.queryParameters.isNotEmpty) {
      AppLogger.debug('  Query Parameters: ${options.queryParameters}');
    }
    
    if (options.data != null) {
      AppLogger.debug('  Body Data: ${options.data}');
    }
    
    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    AppLogger.info(
      '← ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      '✗ ${err.response?.statusCode} '
      '${err.requestOptions.uri}: ${err.message}',
    );
    handler.next(err);
  }
}

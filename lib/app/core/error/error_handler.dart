import 'package:dio/dio.dart';
import 'app_error.dart';

class ErrorHandler {
  static AppError handle(dynamic error, [StackTrace? stackTrace]) {
    if (error is DioException) {
      return _handleDioError(error, stackTrace);
    }
    if (error is AppError) return error;
    return AppError.unknown(error.toString(), stackTrace);
  }

  static AppError _handleDioError(DioException error, StackTrace? st) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return AppError.network(
          'Connection timed out. Check your internet.',
          st: st,
        );
      case DioExceptionType.connectionError:
        return AppError.network('No internet connection.', st: st);
      case DioExceptionType.badResponse:
        return _handleStatusCode(
          error.response?.statusCode,
          error,
          st,
        );
      case DioExceptionType.cancel:
        return AppError.network('Request cancelled.', st: st);
      default:
        return AppError.unknown(
          error.message ?? 'Unknown error',
          st,
        );
    }
  }

  static AppError _handleStatusCode(
    int? code,
    DioException error,
    StackTrace? st,
  ) {
    final message = _extractMessage(error.response?.data) ??
        'Something went wrong.';
    return switch (code) {
      400 => AppError.validation(message),
      401 => AppError.unauthorized(st: st),
      403 => AppError.server(
          'Access denied.',
          statusCode: code,
          st: st,
        ),
      404 => AppError.notFound(message, st: st),
      422 => AppError.validation(message),
      final c when c != null && c >= 500 => AppError.server(
          message,
          statusCode: c,
          st: st,
        ),
      _ => AppError.unknown(message, st),
    };
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map) {
      return data['message'] as String? ??
          data['error'] as String? ??
          data['Error'] as String? ??
          data['detail'] as String?;
    }
    return null;
  }
}

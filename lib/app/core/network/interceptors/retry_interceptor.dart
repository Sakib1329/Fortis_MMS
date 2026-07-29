import 'package:dio/dio.dart';
import '../../utils/app_logger.dart';

/// Retries requests on transient network errors (timeouts, 5xx)
/// with exponential backoff. Includes a circuit-breaker that stops
/// retrying once too many consecutive failures occur.
class RetryInterceptor extends Interceptor {
  RetryInterceptor({
    required this.dio,
    this.maxRetries = 2,
    this.retryDelay = const Duration(milliseconds: 1500),
  });

  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  // ── Circuit breaker state ────────────────────────────────────────
  static const int _circuitThreshold = 5;
  static const Duration _circuitCooldown = Duration(seconds: 30);
  int _consecutiveFailures = 0;
  DateTime? _circuitOpenedAt;

  bool get _isCircuitOpen {
    if (_consecutiveFailures < _circuitThreshold) return false;
    if (_circuitOpenedAt == null) return false;
    // Allow half-open after cooldown
    if (DateTime.now().difference(_circuitOpenedAt!) > _circuitCooldown) {
      _consecutiveFailures = 0;
      _circuitOpenedAt = null;
      return false;
    }
    return true;
  }

  void _recordFailure() {
    _consecutiveFailures++;
    if (_consecutiveFailures >= _circuitThreshold &&
        _circuitOpenedAt == null) {
      _circuitOpenedAt = DateTime.now();
      AppLogger.debug(
        'RetryInterceptor circuit OPEN — '
        'skipping retries for ${_circuitCooldown.inSeconds}s',
      );
    }
  }

  void _recordSuccess() {
    _consecutiveFailures = 0;
    _circuitOpenedAt = null;
  }

  // ── Interceptor hooks ────────────────────────────────────────────

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _recordSuccess();
    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final extra = err.requestOptions.extra;
    final retries = extra['retries'] as int? ?? 0;

    final shouldRetry = !_isCircuitOpen &&
        _isRetryable(err) &&
        retries < maxRetries;

    if (!shouldRetry) {
      _recordFailure();
      return handler.next(err);
    }

    err.requestOptions.extra['retries'] = retries + 1;
    AppLogger.debug(
      'Retrying request (${retries + 1}/$maxRetries)…',
    );

    await Future.delayed(retryDelay * (retries + 1));
    try {
      final response = await dio.fetch(err.requestOptions);
      _recordSuccess();
      handler.resolve(response);
    } catch (e) {
      _recordFailure();
      handler.next(err);
    }
  }

  bool _isRetryable(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError ||
        (err.response?.statusCode != null &&
            err.response!.statusCode! >= 500);
  }
}

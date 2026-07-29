import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../../../routes/app_routes.dart';
import '../api_client.dart';
import '../../utils/app_logger.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final authService = Get.find<AuthService>();
    final token = authService.accessToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Skip 401 handling for retry attempts to prevent infinite loops
    if (err.requestOptions.extra['isRetry'] == true) {
      return handler.next(err);
    }

    if (err.response?.statusCode == 401) {
      final authService = Get.find<AuthService>();
      final refreshed = await authService.refreshToken();
      if (refreshed) {
        // Retry original request with new token
        final opts = err.requestOptions;
        opts.headers['Authorization'] =
            'Bearer ${authService.accessToken}';
        opts.extra['isRetry'] = true;
        try {
          final response = await ApiClient.instance.dio.fetch(opts);
          handler.resolve(response);
          return;
        } on DioException catch (retryErr) {
          AppLogger.error(
            'Token refresh retry failed: $retryErr',
          );
          handler.reject(retryErr);
          return;
        } catch (retryErr, st) {
          AppLogger.error(
            'Token refresh retry unknown error: $retryErr',
          );
          handler.reject(
            DioException(
              requestOptions: opts,
              error: retryErr,
              stackTrace: st,
              type: DioExceptionType.unknown,
            ),
          );
          return;
        }
      }

      // Refresh failed — logout and redirect to login
      await authService.logout();
      Get.offAllNamed(AppRoutes.login);

      handler.reject(err);
      return;
    }

    handler.next(err);
  }
}

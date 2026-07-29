import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../error/app_error.dart';
import '../utils/app_logger.dart';
import '../utils/app_toaster.dart';

abstract class BaseController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final Rx<AppError?> error = Rx<AppError?>(null);

  CancelToken? _cancelToken;

  CancelToken get cancelToken {
    _cancelToken ??= CancelToken();
    return _cancelToken!;
  }

  void setLoading(bool value) => isLoading.value = value;

  void setError(AppError appError) {
    hasError.value = true;
    error.value = appError;
    AppLogger.error(appError.message, appError.stackTrace);
  }

  void clearError() {
    hasError.value = false;
    error.value = null;
  }

  /// Wraps async calls with loading, error handling, and [AppToaster] feedback.
  Future<T?> runAsync<T>(
    Future<T> Function() action, {
    bool showLoading = true,
    bool rethrowError = false,
    bool showErrorToast = true,
    String? successMessage,
    String successTitle = 'Success',
    String errorTitle = 'Error',
  }) async {
    try {
      if (showLoading) setLoading(true);
      clearError();
      final result = await action();
      if (successMessage != null && successMessage.isNotEmpty) {
        AppToaster.showSuccess(successMessage, title: successTitle);
      }
      return result;
    } on AppError catch (e) {
      setError(e);
      if (showErrorToast && !e.isUnauthorized) {
        AppToaster.showError(e.message, title: errorTitle);
      }
      if (rethrowError) rethrow;
      return null;
    } catch (e, st) {
      final appError = AppError.unknown(e.toString(), st);
      setError(appError);
      if (showErrorToast) {
        AppToaster.showError(appError.message, title: errorTitle);
      }
      if (rethrowError) rethrow;
      return null;
    } finally {
      if (showLoading) setLoading(false);
    }
  }

  @override
  void onClose() {
    if (!(_cancelToken?.isCancelled ?? true)) {
      _cancelToken?.cancel('Controller disposed');
    }
    super.onClose();
  }
}

import '../../core/utils/app_toaster.dart';

/// Legacy snackbar API — routes all feedback through [AppToaster] (lib2 style).
class AppSnackbar {
  AppSnackbar._();

  static void success(String message, {String? title}) {
    AppToaster.showSuccess(message, title: title ?? 'Success');
  }

  static void error(String message, {String? title}) {
    AppToaster.showError(message, title: title ?? 'Error');
  }

  static void info(String message, {String? title}) {
    AppToaster.showInfo(message, title: title ?? 'Info');
  }

  static void warning(String message, {String? title}) {
    AppToaster.showWarning(message, title: title ?? 'Warning');
  }
}

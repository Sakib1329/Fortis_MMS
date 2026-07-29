import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/utils/app_toaster.dart';
import '../../../domain/repositories/i_auth_repository.dart';

class ForgotPasswordController extends BaseController {
  ForgotPasswordController(this._repository);

  final IAuthRepository _repository;

  final currentPage = 0.obs;

  late String employeeId;
  final email = ''.obs;

  final pinController = TextEditingController();
  String _storedOtp = '';

  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final newPasswordError = RxnString();
  final confirmPasswordError = RxnString();
  final shakeNewPassword = false.obs;
  final shakeConfirmPassword = false.obs;

  final hasUppercase = false.obs;
  final hasLowercase = false.obs;
  final hasNumber = false.obs;
  final hasSpecial = false.obs;
  final hasMinLength = false.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args is Map) {
      employeeId = args['username'] ?? '';
      email.value = args['email'] ?? '';
    } else {
      employeeId = args as String? ?? '';
    }

    newPasswordController.addListener(_validatePassword);
    confirmPasswordController.addListener(() {
      confirmPasswordError.value = null;
    });
  }

  void _validatePassword() {
    newPasswordError.value = null;
    final pass = newPasswordController.text;
    hasUppercase.value = pass.contains(RegExp(r'[A-Z]'));
    hasLowercase.value = pass.contains(RegExp(r'[a-z]'));
    hasNumber.value = pass.contains(RegExp(r'[0-9]'));
    hasSpecial.value = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    hasMinLength.value = pass.length >= 8;
  }

  Future<void> resendOtp() async {
    await runAsync(
      () => _repository.sendMailOtp(employeeId),
      successMessage: 'A new code has been sent to your email',
    );
  }

  void verifyOtp(String value) {
    if (value.length == 6) {
      _storedOtp = value;
      currentPage.value = 1;
    }
  }

  void _goBackToOtpPage() {
    _storedOtp = '';
    pinController.clear();
    currentPage.value = 0;
  }

  Future<void> resetPassword() async {
    newPasswordError.value = null;
    confirmPasswordError.value = null;
    var valid = true;

    if (newPasswordController.text.trim().isEmpty) {
      newPasswordError.value = 'Secure password is required';
      shakeNewPassword.value = true;
      valid = false;
    }

    if (confirmPasswordController.text.trim() !=
        newPasswordController.text.trim()) {
      confirmPasswordError.value = 'Passwords do not match';
      shakeConfirmPassword.value = true;
      valid = false;
    }

    if (!valid) return;

    if (!hasUppercase.value ||
        !hasLowercase.value ||
        !hasNumber.value ||
        !hasSpecial.value ||
        !hasMinLength.value) {
      newPasswordError.value = 'Password does not meet requirements';
      AppToaster.showError('Security requirements not fully met');
      shakeNewPassword.value = true;
      return;
    }

    try {
      final message = await _repository.verifyOtpAndCreatePassword(
        employeeId,
        _storedOtp,
        newPasswordController.text.trim(),
      );

      final isSuccess = message.toLowerCase().contains('success') ||
          message.toLowerCase().contains('created') ||
          message.toLowerCase().contains('updated');

      if (isSuccess) {
        Get.back();
        AppToaster.showSuccess(message);
      } else {
        AppToaster.showError(
          message.isNotEmpty ? message : 'Reset failed. Please try again.',
        );
        await Future.delayed(const Duration(milliseconds: 500));
        _goBackToOtpPage();
      }
    } catch (_) {
      AppToaster.showError('Something went wrong. Please try again.');
      await Future.delayed(const Duration(milliseconds: 500));
      _goBackToOtpPage();
    }
  }

  @override
  void onClose() {
    pinController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

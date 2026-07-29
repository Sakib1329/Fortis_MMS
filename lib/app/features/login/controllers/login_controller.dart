import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../core/storage/storage_service.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/send_mail_otp_usecase.dart';
import '../../../routes/app_routes.dart';
import 'login_animation_mixin.dart';

class LoginController extends BaseController
    with GetSingleTickerProviderStateMixin, LoginAnimationMixin {
  final LoginUseCase _loginUseCase = Get.find();
  final SendMailOtpUseCase _sendMailOtpUseCase = Get.find();
  final SecureStorage _secureStorage = Get.find();

  Timer? _navTimer;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final rememberMe = false.obs;
  final emailErrorText = RxnString();
  final passwordErrorText = RxnString();
  final shakeEmail = false.obs;
  final shakePassword = false.obs;
  final appVersion = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedCredentials();
    initAnimations();
    _initVersion();
    animController.forward();
  }

  Future<void> _loadSavedCredentials() async {
    final storage = Get.find<StorageService>();
    rememberMe.value = storage.getRememberMe();
    if (rememberMe.value) {
      emailController.text = await _secureStorage.getUsername() ?? '';
      passwordController.text = await _secureStorage.getPassword() ?? '';
    }
  }

  Future<void> _initVersion() async {
    await runAsync(() async {
      final packageInfo = await PackageInfo.fromPlatform();
      appVersion.value = packageInfo.version;
    }, showLoading: false);
  }

  void toggleRememberMe(bool? v) => rememberMe.value = v ?? false;

  bool _validate() {
    emailErrorText.value = null;
    passwordErrorText.value = null;
    var ok = true;
    if (emailController.text.trim().isEmpty) {
      emailErrorText.value = 'User ID is required';
      shakeEmail.value = true;
      ok = false;
    }
    if (passwordController.text.trim().isEmpty) {
      passwordErrorText.value = 'Password cannot be empty';
      shakePassword.value = true;
      ok = false;
    }
    return ok;
  }

  Future<void> login() async {
    if (!_validate()) return;

    await runAsync(() async {
      final user = await _loginUseCase.execute(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      await AuthService.to.saveUserSession(user);

      final storage = Get.find<StorageService>();
      storage.setRememberMe(rememberMe.value);
      if (rememberMe.value) {
        await _secureStorage.saveUsername(emailController.text.trim());
        await _secureStorage.savePassword(passwordController.text.trim());
      } else {
        await _secureStorage.clearCredentials();
      }

      // Use Timer so it can be cancelled in onClose()
      _navTimer = Timer(const Duration(seconds: 2), () {
        Get.offAllNamed(AppRoutes.home);
      });
    }, successMessage: 'Logged in Successfully');
  }

  Future<void> forgotPassword() async {
    final username = emailController.text.trim();
    if (username.isEmpty) {
      emailErrorText.value = 'Enter Employee ID to restore account';
      shakeEmail.value = true;
      return;
    }
    await runAsync(() async {
      final maskedEmail = await _sendMailOtpUseCase.execute(username);
      Get.toNamed(
        AppRoutes.forgotPassword,
        arguments: {'username': username, 'email': maskedEmail},
      );
    });
  }

  @override
  void onClose() {
    _navTimer?.cancel();
    disposeAnimations();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

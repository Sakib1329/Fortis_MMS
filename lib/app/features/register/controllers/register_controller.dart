import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../routes/app_routes.dart';

class RegisterController extends BaseController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void goToLogin() => Get.offAllNamed(AppRoutes.login);

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/storage/storage_service.dart';
import '../app_routes.dart';

class OnboardingMiddleware extends GetMiddleware {
  @override
  int? get priority => 0;

  @override
  RouteSettings? redirect(String? route) {
    final completed = StorageService.instance.readWithDefault<bool>(
      StorageService.onboardingKey,
      false,
    );
    if (!completed && route != AppRoutes.onboarding) {
      return const RouteSettings(name: AppRoutes.onboarding);
    }
    return null;
  }
}

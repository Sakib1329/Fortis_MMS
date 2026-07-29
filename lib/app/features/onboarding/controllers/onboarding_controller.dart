import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/storage/storage_service.dart';
import '../../../routes/app_routes.dart';

class OnboardingController extends BaseController {
  final currentPage = 0.obs;

  void onPageChanged(int index) => currentPage.value = index;

  Future<void> completeOnboarding() async {
    await runAsync(() async {
      StorageService.instance.write(StorageService.onboardingKey, true);
      Get.offAllNamed(AppRoutes.login);
    }, showLoading: true);
  }
}

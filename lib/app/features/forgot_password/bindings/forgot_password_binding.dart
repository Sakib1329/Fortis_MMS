import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.ensureNetworkInfo();
    FeatureDependencies.registerAuth();
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(Get.find<IAuthRepository>()),
    );
  }
}

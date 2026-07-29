import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/usecases/auth/get_app_version_usecase.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/send_mail_otp_usecase.dart';
import '../controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.ensureNetworkInfo();
    FeatureDependencies.registerAuth();
    Get.lazyPut(() => LoginUseCase(Get.find()));
    Get.lazyPut(() => SendMailOtpUseCase(Get.find()));
    Get.lazyPut(() => GetAppVersionUseCase(Get.find()));
    Get.lazyPut<LoginController>(() => LoginController());
  }
}

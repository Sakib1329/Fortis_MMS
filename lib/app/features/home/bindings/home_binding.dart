import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.registerMachineInfo();
    Get.lazyPut(() => GetMachineInfoUseCase(Get.find()));
    Get.lazyPut(() => HomeController(Get.find()));
  }
}

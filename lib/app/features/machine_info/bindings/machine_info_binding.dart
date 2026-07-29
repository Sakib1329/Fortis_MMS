import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import '../controllers/machine_info_controller.dart';

class MachineInfoBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.registerMachineInfo();
    if (!Get.isRegistered<GetMachineInfoUseCase>()) {
      Get.lazyPut(() => GetMachineInfoUseCase(Get.find()));
    }
    Get.lazyPut(() => MachineInfoController(Get.find<GetMachineInfoUseCase>()));
  }
}

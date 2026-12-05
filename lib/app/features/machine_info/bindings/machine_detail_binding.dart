import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../controllers/machine_detail_controller.dart';

class MachineDetailBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.registerMachineInfo();
    Get.lazyPut<MachineDetailController>(() => MachineDetailController());
  }
}

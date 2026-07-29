import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/usecases/machine_tracking/get_tracking_history_usecase.dart';
import '../../../domain/usecases/machine_tracking/search_tracking_machines_usecase.dart';
import '../controllers/machine_tracking_controller.dart';

class MachineTrackingBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.registerMachineAllocation();

    Get.lazyPut(() => GetTrackingHistoryUseCase(Get.find()));
    Get.lazyPut(() => SearchTrackingMachinesUseCase(Get.find()));
    Get.lazyPut(
      () => MachineTrackingController(Get.find(), Get.find()),
    );
  }
}

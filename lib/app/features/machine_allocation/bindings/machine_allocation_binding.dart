import 'package:get/get.dart';

import '../../../core/di/feature_dependencies.dart';
import '../../../domain/usecases/machine_allocation/search_machines_usecase.dart';
import '../../../domain/usecases/machine_allocation/submit_machine_allocations_usecase.dart';
import '../../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import '../controllers/machine_allocation_controller.dart';

class MachineAllocationBinding extends Bindings {
  @override
  void dependencies() {
    FeatureDependencies.registerMachineInfo();
    FeatureDependencies.registerMachineAllocation();
    if (!Get.isRegistered<GetMachineInfoUseCase>()) {
      Get.lazyPut(() => GetMachineInfoUseCase(Get.find()));
    }
    Get.lazyPut(() => SearchMachinesUseCase(Get.find()));
    Get.lazyPut(() => SubmitMachineAllocationsUseCase(Get.find()));
    Get.put(
      MachineAllocationController(
        Get.find<SearchMachinesUseCase>(),
        Get.find<SubmitMachineAllocationsUseCase>(),
        Get.find<GetMachineInfoUseCase>(),
      ),
      permanent: true,
    );
  }
}

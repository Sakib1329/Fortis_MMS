import 'package:get/get.dart';

import 'machine_allocation_binding.dart';
import '../controllers/machine_allocation_controller.dart';
import '../controllers/machine_search_results_controller.dart';

class MachineSearchResultsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<MachineAllocationController>()) {
      MachineAllocationBinding().dependencies();
    }
    Get.lazyPut<MachineSearchResultsController>(
      () => MachineSearchResultsController(),
    );
  }
}

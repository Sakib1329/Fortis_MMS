import 'package:get/get.dart';

import '../controllers/filter_allocation_controller.dart';
import '../controllers/machine_allocation_controller.dart';
import 'machine_allocation_binding.dart';

class FilterAllocationBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<MachineAllocationController>()) {
      MachineAllocationBinding().dependencies();
    }
    Get.lazyPut<FilterAllocationController>(() => FilterAllocationController());
  }
}

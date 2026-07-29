import 'package:get/get.dart';

import 'machine_allocation_binding.dart';
import '../controllers/machine_allocation_controller.dart';
import '../controllers/scanner_allocation_controller.dart';

class ScannerAllocationBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<MachineAllocationController>()) {
      MachineAllocationBinding().dependencies();
    }
    Get.lazyPut<ScannerAllocationController>(
      () => ScannerAllocationController(
        showBulkRouteOnSuccess:
            (Get.arguments as Map<String, dynamic>?)?['showBulkRouteOnSuccess'] ==
                true,
      ),
    );
  }
}

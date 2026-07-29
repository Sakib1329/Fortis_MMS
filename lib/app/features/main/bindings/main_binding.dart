import 'package:get/get.dart';

import '../../home/bindings/home_binding.dart';
import '../../machine_tracking/bindings/machine_tracking_binding.dart';
import '../../machine_allocation/bindings/machine_allocation_binding.dart';
import '../../machine_info/bindings/machine_info_binding.dart';
import '../../settings/bindings/settings_binding.dart';
import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    HomeBinding().dependencies();
    MachineTrackingBinding().dependencies();
    MachineAllocationBinding().dependencies();
    MachineInfoBinding().dependencies();
    SettingsBinding().dependencies();
  }
}

import 'package:get/get.dart';

import '../controllers/machine_detail_controller.dart';

class MachineDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MachineDetailController>(() => MachineDetailController());
  }
}

import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../domain/entities/machine_entity.dart';

class MachineDetailController extends BaseController {
  final machine = Rxn<MachineEntity>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is MachineEntity) {
      machine.value = args;
    }
  }
}

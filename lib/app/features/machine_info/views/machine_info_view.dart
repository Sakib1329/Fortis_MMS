import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/widgets/machine_list/machine_list_body.dart';
import '../../../shared/widgets/machine_list/machine_list_config.dart';
import '../controllers/machine_info_controller.dart';

class MachineInfoView extends BaseView<MachineInfoController> {
  const MachineInfoView({super.key});

  @override
  Widget buildView(BuildContext context) {
    return MachineListBody(
      controller: controller,
      config: MachineListConfig.inventory,
    );
  }
}

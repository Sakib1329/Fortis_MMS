import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/widgets/machine_list/machine_list_body.dart';
import '../../../shared/widgets/machine_list/machine_list_config.dart';
import '../controllers/allocation_history_controller.dart';

class AllocationHistoryView extends BaseView<AllocationHistoryController> {
  const AllocationHistoryView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Allocation History'),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    return MachineListBody(
      controller: controller,
      config: MachineListConfig.allocation,
    );
  }
}

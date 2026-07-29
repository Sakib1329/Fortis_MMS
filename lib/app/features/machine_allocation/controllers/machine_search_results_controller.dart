import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../routes/app_routes.dart';
import '../../../core/utils/app_toaster.dart';
import 'machine_allocation_controller.dart';

class MachineSearchResultsController extends BaseController {
  final MachineAllocationController allocationController = Get.find();

  final machines = <ScannedMachineAllocation>[].obs;
  final selectedIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is List<ScannedMachineAllocation>) {
      machines.assignAll(args);
    }
    selectAllSelectable();
  }

  bool isInQueue(int machineId) =>
      allocationController.scannedAllocations.any((a) => a.machineId == machineId);

  int get selectableCount =>
      machines.where((m) => !isInQueue(m.machineId)).length;

  void selectAllSelectable() {
    selectedIds
      ..clear()
      ..addAll(
        machines
            .where((m) => !isInQueue(m.machineId))
            .map((m) => m.machineId),
      );
    selectedIds.refresh();
  }

  void toggleAll() {
    if (selectedIds.length < selectableCount) {
      selectAllSelectable();
    } else {
      selectedIds.clear();
      selectedIds.refresh();
    }
  }

  void toggleMachine(int machineId, {required bool? selected}) {
    if (selected == true) {
      selectedIds.add(machineId);
    } else {
      selectedIds.remove(machineId);
    }
    selectedIds.refresh();
  }

  void addSelected() {
    final selected = machines
        .where((m) => selectedIds.contains(m.machineId))
        .toList();

    if (selected.isEmpty) {
      AppToaster.showWarning(
        'Select at least one machine.',
        title: 'Selection Required',
      );
      return;
    }

    final added = allocationController.addMachinesToQueue(selected);
    if (added == 0) {
      AppToaster.showWarning(
        'Selected machine(s) are already in the queue.',
        title: 'Already in Queue',
      );
      return;
    }

    if (added < selected.length) {
      AppToaster.showInfo(
        'Added $added machine(s). Others were already in the queue.',
        title: 'Added to Queue',
      );
    } else {
      AppToaster.showSuccess(
        'Added $added machine(s) to the queue.',
      );
    }

    Get.offNamed(AppRoutes.bulkAllocation);
  }
}

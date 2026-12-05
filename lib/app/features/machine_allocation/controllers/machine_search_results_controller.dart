import 'package:flutter/material.dart';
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
  final searchQuery = ''.obs;
  late final TextEditingController searchTextController;

  /// Machines visible after applying the search query.
  List<ScannedMachineAllocation> get filteredMachines {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return machines;
    return machines.where((m) {
      return m.machineCode.toLowerCase().contains(q) ||
          m.machineName.toLowerCase().contains(q) ||
          m.companyName.toLowerCase().contains(q) ||
          m.machineTypeName.toLowerCase().contains(q) ||
          m.originalLocationName.toLowerCase().contains(q);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    searchTextController = TextEditingController();
    searchTextController.addListener(() {
      searchQuery.value = searchTextController.text;
    });
    final args = Get.arguments;
    if (args is List<ScannedMachineAllocation>) {
      machines.assignAll(args);
    }
    selectAllSelectable();
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }

  bool isInQueue(int machineId) =>
      allocationController.scannedAllocations.any((a) => a.machineId == machineId);

  int get selectableCount =>
      machines.where((m) => !isInQueue(m.machineId)).length;

  int get filteredSelectableCount =>
      filteredMachines.where((m) => !isInQueue(m.machineId)).length;

  int get newlySelectedCount => machines
      .where((m) => selectedIds.contains(m.machineId) && !isInQueue(m.machineId))
      .length;

  int get queueCount => allocationController.scannedAllocations.length;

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
    final filteredSelectable = filteredMachines
        .where((m) => !isInQueue(m.machineId))
        .map((m) => m.machineId)
        .toSet();

    final allFilteredSelected = filteredSelectable.every(selectedIds.contains);

    if (!allFilteredSelected) {
      selectedIds.addAll(filteredSelectable);
    } else {
      selectedIds.removeAll(filteredSelectable);
    }
    selectedIds.refresh();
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

    final newSelected = selected.where((m) => !isInQueue(m.machineId)).toList();

    if (newSelected.isEmpty) {
      if (queueCount > 0) {
        Get.offNamed(AppRoutes.bulkAllocation);
        return;
      }
      AppToaster.showWarning(
        'Select at least one machine.',
        title: 'Selection Required',
      );
      return;
    }

    final added = allocationController.addMachinesToQueue(newSelected);

    if (added < newSelected.length) {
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

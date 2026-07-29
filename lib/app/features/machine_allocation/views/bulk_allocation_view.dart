import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../domain/entities/machine_entity.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/app_dialog.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../controllers/machine_allocation_controller.dart';
import 'widgets/allocation_location_search_sheet.dart';
import 'widgets/allocation_machine_list.dart';
import 'widgets/allocation_speed_dial.dart';
import 'widgets/bulk_allocation_app_bar.dart';
import 'widgets/bulk_allocation_bottom_bar.dart';
import 'widgets/bulk_allocation_empty_state.dart';
import 'widgets/bulk_allocation_batch_settings.dart';

class BulkAllocationView extends BaseView<MachineAllocationController> {
  const BulkAllocationView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return BulkAllocationAppBar(controller: controller);
  }

  @override
  Widget? buildFloatingActionButton(BuildContext context) {
    return AllocationSpeedDialFab(
      controller: controller,
      heroTagPrefix: 'bulk',
      showBulkRouteOnSuccess: false,
    );
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return Obx(
      () => controller.scannedAllocations.isEmpty
          ? const SizedBox.shrink()
          : BulkAllocationBottomBar(controller: controller),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Obx(() {
          if (controller.scannedAllocations.isEmpty) {
            return BulkAllocationEmptyState(controller: controller);
          }
          return Column(
            children: [
              BulkAllocationBatchSettings(
                controller: controller,
                onPickLocation: () => _pickBatchLocation(context),
                onPickDate: () => _pickBatchDate(context),
              ),
              Expanded(
                child: AllocationMachineList(
                  controller: controller,
                  onPickLocation: _pickLocation,
                  onConfirmRemove: _confirmRemoveMachine,
                ),
              ),
            ],
          );
        }),
        AllocationFabDimOverlay(controller: controller, active: true),
      ],
    );
  }

  Future<void> _pickBatchLocation(BuildContext context) async {
    var locations = controller.filterOptions['LocationID'] ?? [];
    if (locations.isEmpty) {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      await controller.loadFilterOptionsIfNeeded();
      if (Get.isDialogOpen ?? false) Get.back();
      locations = controller.filterOptions['LocationID'] ?? [];
    }
    if (locations.isEmpty) {
      AppSnackbar.info('No locations found. Please check connection.');
      return;
    }
    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AllocationLocationSearchSheet(
        locations: locations,
        selectedId: controller.batchLocationId.value,
        onSelected: (loc) {
          controller.batchLocationId.value = loc.id;
          controller.batchLocationName.value = loc.name;
        },
      ),
    );
  }

  Future<void> _pickBatchDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = controller.batchAllocationDate.value ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isAfter(today) ? today : initial,
      firstDate: DateTime(2000),
      lastDate: today,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            onSurface: Colors.black87,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      controller.batchAllocationDate.value = picked;
    }
  }

  Future<void> _pickLocation(
    BuildContext context,
    ScannedMachineAllocation allocation,
  ) async {
    var locations = controller.filterOptions['LocationID'] ?? [];
    if (locations.isEmpty) {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      await controller.loadFilterOptionsIfNeeded();
      if (Get.isDialogOpen ?? false) Get.back();
      locations = controller.filterOptions['LocationID'] ?? [];
    }
    if (locations.isEmpty) {
      AppSnackbar.info('No locations found. Please check connection.');
      return;
    }
    if (!context.mounted) return;
    _showLocationSearchSheet(context, allocation, locations);
  }

  void _showLocationSearchSheet(
    BuildContext context,
    ScannedMachineAllocation allocation,
    List<MachineFilterOption> locations,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AllocationLocationSearchSheet(
        locations: locations,
        selectedId: allocation.selectedLocationId.value,
        onSelected: (loc) {
          allocation.selectedLocationId.value = loc.id;
          allocation.selectedLocationName.value = loc.name;
          controller.clearLocationError(allocation.machineId);
        },
      ),
    );
  }

  Future<void> _confirmRemoveMachine(
    BuildContext context,
    ScannedMachineAllocation allocation,
  ) async {
    final confirmed = await AppDialog.confirm(
      title: 'Remove machine?',
      message:
          'Remove ${allocation.machineCode} from the allocation queue? This cannot be undone.',
      confirmLabel: 'Remove',
      cancelLabel: 'Cancel',
      isDanger: true,
    );
    if (!confirmed) return;

    controller.scannedAllocations.removeWhere(
      (a) => a.machineId == allocation.machineId,
    );
    controller.expandedMachineIds.remove(allocation.machineId);
    controller.clearLocationError(allocation.machineId);
    if (controller.scannedAllocations.isEmpty) Get.back();
  }
}

import 'package:get/get.dart';

import '../../../core/utils/app_toaster.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';

/// Mixin for batch allocation settings (apply/clear date + location
/// across all queued machines).
mixin BatchAllocationMixin on GetxController {
  // These must be provided by the host controller
  RxList<ScannedMachineAllocation> get scannedAllocations;
  void clearLocationError(int machineId);

  // Batch state
  final RxBool isBatchSettingsOpen = false.obs;
  final RxInt batchLocationId = 0.obs;
  final RxString batchLocationName = ''.obs;
  final Rx<DateTime?> batchAllocationDate = Rx<DateTime?>(null);

  void toggleBatchSettings() =>
      isBatchSettingsOpen.value = !isBatchSettingsOpen.value;

  void applyBatchSettings() {
    final hasLocation = batchLocationId.value != 0;
    final hasDate = batchAllocationDate.value != null;

    if (!hasLocation && !hasDate) {
      AppToaster.showWarning(
        'Please configure at least one setting to apply.',
        title: 'Nothing to Apply',
      );
      return;
    }

    var updatedCount = 0;
    for (final alloc in scannedAllocations) {
      if (hasLocation) {
        alloc.selectedLocationId.value = batchLocationId.value;
        alloc.selectedLocationName.value = batchLocationName.value;
        clearLocationError(alloc.machineId);
      }
      if (hasDate) {
        alloc.allocationDate.value = batchAllocationDate.value!;
      }
      updatedCount++;
    }

    if (updatedCount > 0) {
      AppToaster.showSuccess(
        'Applied batch settings to $updatedCount machine(s).',
        title: 'Batch Update',
      );
      isBatchSettingsOpen.value = false;
    }
  }

  void clearBatchSettings() {
    batchLocationId.value = 0;
    batchLocationName.value = '';
    batchAllocationDate.value = null;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    for (final alloc in scannedAllocations) {
      alloc.selectedLocationId.value = 0;
      alloc.selectedLocationName.value = '';
      alloc.allocationDate.value = today;
    }
  }
}

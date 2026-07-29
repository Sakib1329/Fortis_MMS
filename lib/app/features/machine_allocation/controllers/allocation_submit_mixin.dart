import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/utils/app_toaster.dart';
import '../../../domain/entities/allocation_filters.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../domain/usecases/machine_allocation/submit_machine_allocations_usecase.dart';

/// Mixin for submitting allocations (bulk + single).
mixin AllocationSubmitMixin on BaseController {
  SubmitMachineAllocationsUseCase get submitUseCase;
  String get userID;
  RxList<ScannedMachineAllocation> get scannedAllocations;
  RxSet<int> get expandedMachineIds;
  void clearAllLocationErrors();

  final RxBool isSubmitting = false.obs;
  final RxInt submittingMachineId = 0.obs;

  Future<({int successCount, int failCount, List<String> errors})>
      submitAllocations() async {
    if (scannedAllocations.isEmpty) {
      return (successCount: 0, failCount: 0, errors: <String>[]);
    }

    isSubmitting.value = true;
    submittingMachineId.value = -1;
    final count = scannedAllocations.length;

    final result = await runAsync(() async {
      final payloads = scannedAllocations
          .map(
            (a) => AllocationSubmitDetail(
              machineId: a.machineId,
              locationId: a.selectedLocationId.value,
              allocationDate: a.allocationDate.value,
              remarks: a.remarks.value,
            ),
          )
          .toList();

      return submitUseCase.execute(userID: userID, details: payloads);
    }, showLoading: false);

    isSubmitting.value = false;
    submittingMachineId.value = 0;

    if (result == null) {
      return (
        successCount: 0,
        failCount: count,
        errors: <String>['Submit failed'],
      );
    }

    if (result.success) {
      scannedAllocations.clear();
      clearAllLocationErrors();
      return (successCount: count, failCount: 0, errors: <String>[]);
    }

    AppToaster.showError(
      result.message.isNotEmpty ? result.message : 'Submit failed.',
      title: 'Save Failed',
    );
    return (
      successCount: 0,
      failCount: count,
      errors: <String>[result.message],
    );
  }

  Future<void> submitSingleAllocation(
    ScannedMachineAllocation allocation,
  ) async {
    if (allocation.selectedLocationId.value == 0) {
      AppToaster.showWarning(
        'Assign a location for ${allocation.machineCode} before saving.',
        title: 'Location Required',
      );
      return;
    }

    isSubmitting.value = true;
    submittingMachineId.value = allocation.machineId;

    final result = await runAsync(() async {
      final payload = AllocationSubmitDetail(
        machineId: allocation.machineId,
        locationId: allocation.selectedLocationId.value,
        allocationDate: allocation.allocationDate.value,
        remarks: allocation.remarks.value,
      );

      return submitUseCase.execute(userID: userID, details: [payload]);
    }, showLoading: false);

    isSubmitting.value = false;
    submittingMachineId.value = 0;

    if (result == null) {
      AppToaster.showError('Allocation failed.', title: 'Save Failed');
      return;
    }

    if (result.success) {
      scannedAllocations.removeWhere(
        (a) => a.machineId == allocation.machineId,
      );
      expandedMachineIds.remove(allocation.machineId);

      AppToaster.showSuccess(
        'Machine ${allocation.machineCode} allocated successfully.',
        title: 'Success',
      );

      if (scannedAllocations.isEmpty) {
        Get.back();
      }
    } else {
      AppToaster.showError(
        result.message.isNotEmpty ? result.message : 'Allocation failed.',
        title: 'Save Failed',
      );
    }
  }
}

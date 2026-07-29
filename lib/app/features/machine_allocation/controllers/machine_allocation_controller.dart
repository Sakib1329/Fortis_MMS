import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/storage/storage_service.dart';
import '../../../core/utils/app_toaster.dart';
import '../../../domain/entities/allocation_filters.dart';
import '../../../domain/entities/machine_entity.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../domain/usecases/machine_allocation/search_machines_usecase.dart';
import '../../../domain/usecases/machine_allocation/submit_machine_allocations_usecase.dart';
import '../../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import 'allocation_submit_mixin.dart';
import 'batch_allocation_mixin.dart';

class MachineAllocationController extends BaseController
    with BatchAllocationMixin, AllocationSubmitMixin {
  MachineAllocationController(
    this._searchUseCase,
    this._submitUseCase,
    this._machineInfoUseCase,
  );

  final SearchMachinesUseCase _searchUseCase;
  final SubmitMachineAllocationsUseCase _submitUseCase;
  final GetMachineInfoUseCase _machineInfoUseCase;

  late final String _userID;

  // Mixin accessors
  @override
  SubmitMachineAllocationsUseCase get submitUseCase => _submitUseCase;
  @override
  String get userID => _userID;

  final RxMap<String, List<MachineFilterOption>> filterOptions =
      <String, List<MachineFilterOption>>{}.obs;

  @override
  final RxList<ScannedMachineAllocation> scannedAllocations =
      <ScannedMachineAllocation>[].obs;

  @override
  final RxSet<int> expandedMachineIds = <int>{}.obs;
  final RxBool showErrors = false.obs;
  final RxBool isFabOpen = false.obs;

  void toggleFab() => isFabOpen.value = !isFabOpen.value;

  @override
  void onInit() {
    super.onInit();
    _userID =
        Get.find<StorageService>().getUser()?['userId']?.toString() ?? '';
    loadFilterOptionsIfNeeded();
  }

  void toggleExpand(int machineId) {
    if (expandedMachineIds.contains(machineId)) {
      expandedMachineIds.remove(machineId);
    } else {
      expandedMachineIds.add(machineId);
    }
  }

  @override
  void clearLocationError(int machineId) {
    // Handled reactively via showErrors and selectedLocationId
  }

  @override
  void clearAllLocationErrors() => showErrors.value = false;

  int? validateLocationsBeforeSubmit() {
    showErrors.value = true;
    for (final alloc in scannedAllocations) {
      if (alloc.selectedLocationId.value == 0) {
        return alloc.machineId;
      }
    }
    return null;
  }

  Future<void> loadFilterOptionsIfNeeded() async {
    if (filterOptions.isNotEmpty) return;

    await runAsync(() async {
      final response = await _machineInfoUseCase.execute(
        pageNo: 1,
        pageSize: 1,
        userID: _userID,
        searchField: 'IsActive',
        searchVal: 'true',
        spName: 'spMachineAllocation',
        cancelToken: cancelToken,
      );
      filterOptions.assignAll(response.filterOptions);
    }, showLoading: false);
  }

  Future<List<ScannedMachineAllocation>> fetchMachinesByFilter({
    int? companyMasterId,
    int? machineTypeId,
    int? machineCategoryId,
    int? machineSubCategoryId,
    int? machineStatusId,
    int? locationId,
    String? machineSerialNo,
  }) async {
    final result = await runAsync(() async {
      final rows = await _searchUseCase.execute(
        userID: _userID,
        filters: AllocationSearchFilters(
          companyMasterId: companyMasterId,
          machineTypeId: machineTypeId,
          machineCategoryId: machineCategoryId,
          machineSubCategoryId: machineSubCategoryId,
          machineStatusId: machineStatusId,
          locationId: locationId,
          machineSerialNo: machineSerialNo,
        ),
        cancelToken: cancelToken,
      );
      if (rows.isEmpty) {
        AppToaster.showError(
          'No machines found matching your filters.',
          title: 'Not Found',
        );
        return <ScannedMachineAllocation>[];
      }
      return _withMatchedLocations(rows);
    }, showLoading: false);

    return result ?? [];
  }

  int addMachinesToQueue(List<ScannedMachineAllocation> machines) {
    var added = 0;
    for (final machine in machines) {
      if (scannedAllocations
          .any((item) => item.machineId == machine.machineId)) {
        continue;
      }
      scannedAllocations.add(machine);
      added++;
    }
    return added;
  }

  Future<bool> fetchMachineBySerial(
    String serialId, {
    bool showToast = true,
  }) async {
    final result = await runAsync(() async {
      final rows = await _searchUseCase.execute(
        userID: _userID,
        filters: AllocationSearchFilters(machineSerialNo: serialId),
        cancelToken: cancelToken,
      );
      if (rows.isEmpty) {
        AppToaster.showError(
          'No machine found with serial ID: $serialId',
          title: 'Not Found',
        );
        return false;
      }
      final machine = rows.first;
      if (scannedAllocations
          .any((item) => item.machineId == machine.machineId)) {
        AppToaster.showWarning(
          'Machine ${machine.machineCode} is already in the list.',
          title: 'Already Scanned',
        );
        return false;
      }
      _matchLocationFromOptions(machine);
      scannedAllocations.add(machine);
      if (showToast) {
        AppToaster.showSuccess(
          'Machine ${machine.machineCode} added to the queue.',
        );
      }
      return true;
    }, showLoading: false);

    return result ?? false;
  }

  // ── Private helpers ─────────────────────────────────────────────────

  void _matchLocationFromOptions(ScannedMachineAllocation scanned) {
    if (scanned.selectedLocationId.value != 0 ||
        scanned.selectedLocationName.value.isEmpty) {
      return;
    }
    final locOptions = filterOptions['LocationID'];
    if (locOptions == null) return;

    final searchName =
        scanned.selectedLocationName.value.trim().toLowerCase();
    for (final option in locOptions) {
      if (option.name.trim().toLowerCase() == searchName) {
        scanned.selectedLocationId.value = option.id;
        break;
      }
    }
  }

  List<ScannedMachineAllocation> _withMatchedLocations(
    List<ScannedMachineAllocation> rows,
  ) {
    for (final row in rows) {
      _matchLocationFromOptions(row);
    }
    return rows;
  }
}

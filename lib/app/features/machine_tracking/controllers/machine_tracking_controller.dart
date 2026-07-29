import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/storage/storage_service.dart';
import '../../../core/utils/app_toaster.dart';
import '../../../domain/entities/allocation_filters.dart';
import '../../../domain/entities/machine_tracking_history.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../domain/usecases/machine_tracking/get_tracking_history_usecase.dart';
import '../../../domain/usecases/machine_tracking/search_tracking_machines_usecase.dart';
import '../../../routes/app_routes.dart';
import '../../machine_allocation/controllers/machine_allocation_controller.dart';

class MachineTrackingController extends BaseController {
  final GetTrackingHistoryUseCase _getTrackingHistoryUseCase;
  final SearchTrackingMachinesUseCase _searchUseCase;

  MachineTrackingController(
    this._getTrackingHistoryUseCase,
    this._searchUseCase,
  );

  final MachineAllocationController allocationController = Get.find();

  // ── Filter fields (used on the search/filter page) ────────────────────────
  final serialController = TextEditingController();

  final companyId = RxnInt();
  final machineTypeId = RxnInt();
  final machineCategoryId = RxnInt();
  final machineSubCategoryId = RxnInt();
  final machineStatusId = RxnInt();
  final locationId = RxnInt();

  final isSearching = false.obs;

  // ── Results (shared with results page via reactive list) ──────────────────
  final searchResults = <ScannedMachineAllocation>[].obs;

  // ── Live search on results page ───────────────────────────────────────────
  final resultSearchController = TextEditingController();
  final isLiveSearching = false.obs;
  Timer? _debounce;

  late final String _userID;

  @override
  void onInit() {
    super.onInit();
    _userID = Get.find<StorageService>().getUser()?['userId']?.toString() ?? '';
  }

  bool get hasAnyCriteria =>
      companyId.value != null ||
      machineTypeId.value != null ||
      machineCategoryId.value != null ||
      machineSubCategoryId.value != null ||
      machineStatusId.value != null ||
      locationId.value != null ||
      serialController.text.trim().isNotEmpty;

  int? selectedIdForKey(String key) {
    switch (key) {
      case 'CompanyMasterID':
        return companyId.value;
      case 'MachineTypeID':
        return machineTypeId.value;
      case 'MachineCategoryID':
        return machineCategoryId.value;
      case 'MachineSubCategoryID':
        return machineSubCategoryId.value;
      case 'MachineStatusID':
        return machineStatusId.value;
      case 'LocationID':
        return locationId.value;
      default:
        return null;
    }
  }

  void setSelectedIdForKey(String key, int? id) {
    switch (key) {
      case 'CompanyMasterID':
        companyId.value = id;
      case 'MachineTypeID':
        machineTypeId.value = id;
      case 'MachineCategoryID':
        machineCategoryId.value = id;
      case 'MachineSubCategoryID':
        machineSubCategoryId.value = id;
      case 'MachineStatusID':
        machineStatusId.value = id;
      case 'LocationID':
        locationId.value = id;
    }
  }

  String? displayNameForKey(String key) {
    final id = selectedIdForKey(key);
    if (id == null) return null;
    final options = allocationController.filterOptions[key];
    if (options == null) return null;
    for (final option in options) {
      if (option.id == id) return option.name;
    }
    return null;
  }

  AllocationSearchFilters _buildFilters() {
    return AllocationSearchFilters(
      companyMasterId: companyId.value,
      machineTypeId: machineTypeId.value,
      machineCategoryId: machineCategoryId.value,
      machineSubCategoryId: machineSubCategoryId.value,
      machineStatusId: machineStatusId.value,
      locationId: locationId.value,
      machineSerialNo: serialController.text.trim().isEmpty
          ? null
          : serialController.text.trim(),
    );
  }

  // ── Cached full results for local filtering on the results page ──────────
  final _fullResults = <ScannedMachineAllocation>[];

  // ── Initial search (from filter page) ────────────────────────────────────
  Future<void> search() async {
    if (!hasAnyCriteria) {
      AppToaster.showWarning(
        'Select at least one filter or enter a serial number.',
        title: 'Filters Required',
      );
      return;
    }

    if (allocationController.filterOptions.isEmpty) {
      AppToaster.showInfo(
        'Filter options are still loading. Please try again shortly.',
      );
      return;
    }

    isSearching.value = true;
    final results = await runAsync(() async {
      final rows = await _searchUseCase.execute(
        userID: _userID,
        filters: _buildFilters(),
        cancelToken: cancelToken,
      );
      if (rows.isEmpty) {
        AppToaster.showError(
          'No machines found matching your filters.',
          title: 'Not Found',
        );
        return <ScannedMachineAllocation>[];
      }
      return rows;
    }, showLoading: false);

    isSearching.value = false;

    if (results != null && results.isNotEmpty) {
      _fullResults
        ..clear()
        ..addAll(results);
      searchResults.assignAll(results);
      resultSearchController.clear();
      Get.toNamed(AppRoutes.trackingResults);
    }
  }

  // ── Live search from results page (local filter by MachineCode) ──────────
  void onResultSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      _runLiveSearch(query.trim());
    });
  }

  Future<void> _runLiveSearch(String query) async {
    isLiveSearching.value = true;

    if (query.isEmpty) {
      // Show all results when search is cleared
      searchResults.assignAll(_fullResults);
    } else {
      // Local filter across multiple fields
      final lower = query.toLowerCase();
      final filtered = _fullResults.where((m) {
        return m.machineCode.toLowerCase().contains(lower) ||
            m.machineSerialId.toLowerCase().contains(lower) ||
            m.machineName.toLowerCase().contains(lower) ||
            m.brandName.toLowerCase().contains(lower) ||
            m.machineModelNo.toLowerCase().contains(lower);
      }).toList();
      searchResults.assignAll(filtered);
    }

    isLiveSearching.value = false;
  }

  Future<List<MachineTrackingHistory>> fetchTrackingHistory(int machineId) async {
    final history = await runAsync(() async {
      return await _getTrackingHistoryUseCase.execute(
        userID: _userID,
        machineID: machineId,
        cancelToken: cancelToken,
      );
    }, showLoading: true);
    return history ?? [];
  }

  @override
  void onClose() {
    serialController.dispose();
    resultSearchController.dispose();
    _debounce?.cancel();
    super.onClose();
  }
}

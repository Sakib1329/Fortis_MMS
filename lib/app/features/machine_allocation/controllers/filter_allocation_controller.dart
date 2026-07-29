import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../core/utils/app_toaster.dart';
import 'machine_allocation_controller.dart';

class FilterAllocationController extends BaseController {
  final MachineAllocationController allocationController = Get.find();

  final serialController = TextEditingController();

  final companyId = RxnInt();
  final machineTypeId = RxnInt();
  final machineCategoryId = RxnInt();
  final machineSubCategoryId = RxnInt();
  final machineStatusId = RxnInt();
  final locationId = RxnInt();

  final isSearching = false.obs;

  static const dropdownFields = <({String key, String label, IconData icon})>[
    (key: 'CompanyMasterID', label: 'Company', icon: Icons.business_rounded),
    (
      key: 'MachineTypeID',
      label: 'Machine Type',
      icon: Icons.precision_manufacturing_rounded,
    ),
    (
      key: 'MachineCategoryID',
      label: 'Machine Category',
      icon: Icons.category_rounded,
    ),
    (
      key: 'MachineSubCategoryID',
      label: 'Machine Sub Category',
      icon: Icons.subdirectory_arrow_right_rounded,
    ),
    (
      key: 'MachineStatusID',
      label: 'Machine Status',
      icon: Icons.info_outline_rounded,
    ),
    (key: 'LocationID', label: 'Location', icon: Icons.location_on_rounded),
  ];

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
    final results = await allocationController.fetchMachinesByFilter(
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
    isSearching.value = false;

    if (results.isEmpty) return;
    await Get.toNamed(AppRoutes.searchResultsAllocation, arguments: results);
  }

  @override
  void onClose() {
    serialController.dispose();
    super.onClose();
  }
}

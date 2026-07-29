import 'package:get/get.dart';

import 'machine_entity.dart';

/// In-memory model for machines in the bulk allocation queue.
class ScannedMachineAllocation {
  final int machineId;
  final String machineCode;
  final String machineName;
  final String machineSerialId;
  final String brandName;
  final String machineModelNo;
  final String companyName;
  final String machineTypeName;
  final String machineCategoryName;
  final String machineSubCategoryName;
  final bool isActive;
  final String originalLocationName;
  final String originalAllocationDateStr;
  final String originalRemarks;
  final String status;
  final String allocatedBy;

  final RxInt selectedLocationId;
  final RxString selectedLocationName;
  final Rx<DateTime> allocationDate;
  final RxString remarks;

  ScannedMachineAllocation({
    required this.machineId,
    required this.machineCode,
    required this.machineName,
    required this.machineSerialId,
    required this.brandName,
    required this.machineModelNo,
    required this.companyName,
    required this.machineTypeName,
    required this.machineCategoryName,
    required this.machineSubCategoryName,
    required this.isActive,
    required this.originalLocationName,
    required this.originalAllocationDateStr,
    required this.originalRemarks,
    this.status = '',
    this.allocatedBy = '',
    int? initialLocationId,
    String? initialLocationName,
    DateTime? initialAllocationDate,
    String? initialRemarks,
  })  : selectedLocationId = (initialLocationId ?? 0).obs,
        selectedLocationName = (initialLocationName ?? '').obs,
        allocationDate = Rx<DateTime>(
          initialAllocationDate ??
              DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
        ),
        remarks = (initialRemarks ?? '').obs {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (allocationDate.value.isAfter(today)) {
      allocationDate.value = today;
    }
  }

  factory ScannedMachineAllocation.fromJson(Map<String, Object?> json) {
    final allocationDateStr = json['AllocationDate']?.toString() ?? '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Priority: Status (from POST tracking endpoint) > MachineStatusName (from GET paginated) > isActive fallback
    var statusVal = '';
    final rawStatus = json['Status'];
    if (rawStatus != null && rawStatus.toString().trim().isNotEmpty) {
      statusVal = rawStatus.toString().trim();
    }
    if (statusVal.isEmpty) {
      final rawStatusLower = json['status'];
      if (rawStatusLower != null && rawStatusLower.toString().trim().isNotEmpty) {
        statusVal = rawStatusLower.toString().trim();
      }
    }
    if (statusVal.isEmpty) {
      final msn = json['MachineStatusName'];
      if (msn != null && msn.toString().trim().isNotEmpty) {
        statusVal = msn.toString().trim();
      }
    }
    if (statusVal.isEmpty) {
      final psn = json['PrintedStatusName'];
      if (psn != null && psn.toString().trim().isNotEmpty) {
        statusVal = psn.toString().trim();
      }
    }
    final isAct = json['IsActive'] == true || json['IsActive']?.toString().toLowerCase() == 'true';
    if (statusVal.isEmpty) {
      statusVal = isAct ? 'Active' : 'Inactive';
    }

    return ScannedMachineAllocation(
      machineId: int.tryParse(json['MachineID'].toString()) ?? 0,
      machineCode: json['MachineCode']?.toString() ?? '',
      machineName: json['MachineName']?.toString() ?? '',
      machineSerialId: json['MachineSerialID']?.toString() ?? '',
      brandName: json['BrandName']?.toString() ?? '',
      machineModelNo: json['MachineModelNo']?.toString() ?? '',
      companyName: json['CompanyName']?.toString() ?? '',
      machineTypeName: json['MachineTypeName']?.toString() ?? '',
      machineCategoryName: json['MachineCategoryName']?.toString() ?? '',
      machineSubCategoryName: json['MachineSubCategoryName']?.toString() ?? '',
      isActive: isAct,
      originalLocationName: json['LocationName']?.toString() ?? '',
      originalAllocationDateStr: allocationDateStr,
      originalRemarks: json['Remarks']?.toString() ?? '',
      status: statusVal,
      allocatedBy: json['AllocatedBy']?.toString() ?? '',
      initialLocationId: 0,
      initialLocationName: '',
      initialAllocationDate: today,
      initialRemarks: '',
    );
  }

  MachineEntity toMachineEntity() {
    return MachineEntity(
      machineId: machineId,
      machineCode: machineCode,
      machineName: machineName,
      machineShortName: '',
      companyMasterId: 0,
      companyName: companyName,
      machineTypeId: 0,
      machineTypeName: machineTypeName,
      machineCategoryId: 0,
      machineCategoryName: machineCategoryName,
      machineSubCategoryId: 0,
      machineSubCategoryName: machineSubCategoryName,
      brandId: 0,
      brandName: brandName,
      typeOfPurchaseId: 0,
      typeOfPurchaseName: '',
      machineStatusId: 0,
      machineStatusName: isActive ? 'Active' : 'Available',
      printedStatusId: 0,
      printedStatusName: '',
      lubricantOilTypeId: 0,
      lubricantOilTypeName: '',
      stitchTypeId: 0,
      stitchTypeName: '',
      machineSerialId: int.tryParse(machineSerialId) ?? 0,
      machineModelNo: machineModelNo,
      machineLocation: originalLocationName,
      rate: 0.0,
      preventiveScheduleDays: 0,
      manufacturersSerialNumber: machineSerialId,
      lubricantFrequencyDays: 0,
      transferredFrom: '',
      purchaseOrRentedDate: '',
      lastPreventiveServiceDate: '',
      isActive: isActive,
      remarks: originalRemarks,
      locationId: selectedLocationId.value,
      locationName: selectedLocationName.value,
      totalRecords: 0,
      totalPages: 0,
    );
  }
}

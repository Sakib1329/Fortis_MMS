/// Search filters for machine allocation lookup.
class AllocationSearchFilters {
  final int? companyMasterId;
  final int? machineTypeId;
  final int? machineCategoryId;
  final int? machineSubCategoryId;
  final int? machineStatusId;
  final int? locationId;
  final String? machineSerialNo;

  const AllocationSearchFilters({
    this.companyMasterId,
    this.machineTypeId,
    this.machineCategoryId,
    this.machineSubCategoryId,
    this.machineStatusId,
    this.locationId,
    this.machineSerialNo,
  });

  bool get hasCriteria =>
      companyMasterId != null ||
      machineTypeId != null ||
      machineCategoryId != null ||
      machineSubCategoryId != null ||
      machineStatusId != null ||
      locationId != null ||
      (machineSerialNo != null && machineSerialNo!.trim().isNotEmpty);
}

/// Single row in a bulk allocation submit request.
class AllocationSubmitDetail {
  final int machineId;
  final int locationId;
  final DateTime allocationDate;
  final String remarks;

  const AllocationSubmitDetail({
    required this.machineId,
    required this.locationId,
    required this.allocationDate,
    this.remarks = '',
  });
}

/// Result of a bulk allocation submit.
class AllocationSubmitResult {
  final bool success;
  final String message;

  const AllocationSubmitResult({
    required this.success,
    required this.message,
  });
}

import '../../../domain/entities/allocation_filters.dart';

/// Data-layer search request for machine allocation API.
class AllocationSearchRequest {
  final int? companyMasterId;
  final int? machineTypeId;
  final int? machineCategoryId;
  final int? machineSubCategoryId;
  final int? machineStatusId;
  final int? locationId;
  final String? machineSerialNo;

  const AllocationSearchRequest({
    this.companyMasterId,
    this.machineTypeId,
    this.machineCategoryId,
    this.machineSubCategoryId,
    this.machineStatusId,
    this.locationId,
    this.machineSerialNo,
  });

  factory AllocationSearchRequest.fromDomain(AllocationSearchFilters filters) {
    return AllocationSearchRequest(
      companyMasterId: filters.companyMasterId,
      machineTypeId: filters.machineTypeId,
      machineCategoryId: filters.machineCategoryId,
      machineSubCategoryId: filters.machineSubCategoryId,
      machineStatusId: filters.machineStatusId,
      locationId: filters.locationId,
      machineSerialNo: filters.machineSerialNo,
    );
  }
}

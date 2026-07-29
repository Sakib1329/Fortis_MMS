/// Data-layer DTO for multipart submit rows.
class AllocationSubmitPayload {
  final int machineId;
  final int locationId;
  final DateTime allocationDate;
  final String remarks;

  const AllocationSubmitPayload({
    required this.machineId,
    required this.locationId,
    required this.allocationDate,
    this.remarks = '',
  });
}

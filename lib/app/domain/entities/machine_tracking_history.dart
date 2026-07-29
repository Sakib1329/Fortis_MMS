class MachineTrackingHistory {
  final int machineAllocationId;
  final int machineId;
  final int locationId;
  final String locationName;
  final DateTime allocationDate;
  final String remarks;
  final bool isActive;
  final String status;

  MachineTrackingHistory({
    required this.machineAllocationId,
    required this.machineId,
    required this.locationId,
    required this.locationName,
    required this.allocationDate,
    required this.remarks,
    required this.isActive,
    required this.status,
  });

  factory MachineTrackingHistory.fromJson(Map<String, dynamic> json) {
    return MachineTrackingHistory(
      machineAllocationId: int.tryParse(json['MachineAllocationID'].toString()) ?? 0,
      machineId: int.tryParse(json['MachineID'].toString()) ?? 0,
      locationId: int.tryParse(json['LocationID'].toString()) ?? 0,
      locationName: json['LocationName']?.toString() ?? '',
      allocationDate: DateTime.tryParse(json['AllocationDate']?.toString() ?? '') ?? DateTime.now(),
      remarks: json['Remarks']?.toString() ?? '',
      isActive: json['IsActive'] == true || json['IsActive']?.toString().toLowerCase() == 'true',
      status: json['Status']?.toString() ?? '',
    );
  }
}

import 'package:dio/dio.dart';

import '../entities/allocation_filters.dart';
import '../entities/scanned_machine_allocation.dart';
import '../entities/machine_tracking_history.dart';

abstract class IMachineAllocationRepository {
  Future<List<ScannedMachineAllocation>> searchMachines({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  });

  Future<AllocationSubmitResult> submitAllocationDetails({
    required String userID,
    required List<AllocationSubmitDetail> details,
    CancelToken? cancelToken,
  });

  Future<List<MachineTrackingHistory>> getMachineTrackingHistory({
    required String userID,
    required int machineID,
    CancelToken? cancelToken,
  });

  Future<List<ScannedMachineAllocation>> searchTrackingMachines({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  });
}

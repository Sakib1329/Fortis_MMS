import 'package:dio/dio.dart';

import '../../entities/allocation_filters.dart';
import '../../entities/scanned_machine_allocation.dart';
import '../../repositories/i_machine_allocation_repository.dart';

class SearchTrackingMachinesUseCase {
  final IMachineAllocationRepository _repository;

  SearchTrackingMachinesUseCase(this._repository);

  Future<List<ScannedMachineAllocation>> execute({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  }) {
    return _repository.searchTrackingMachines(
      userID: userID,
      filters: filters,
      cancelToken: cancelToken,
    );
  }
}

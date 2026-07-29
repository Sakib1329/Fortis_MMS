import 'package:dio/dio.dart';

import '../../entities/allocation_filters.dart';
import '../../entities/scanned_machine_allocation.dart';
import '../../repositories/i_machine_allocation_repository.dart';

class SearchMachinesUseCase {
  final IMachineAllocationRepository _repository;

  SearchMachinesUseCase(this._repository);

  Future<List<ScannedMachineAllocation>> execute({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  }) {
    return _repository.searchMachines(
      userID: userID,
      filters: filters,
      cancelToken: cancelToken,
    );
  }
}

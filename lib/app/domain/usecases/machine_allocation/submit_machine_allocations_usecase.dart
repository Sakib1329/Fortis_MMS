import 'package:dio/dio.dart';

import '../../entities/allocation_filters.dart';
import '../../repositories/i_machine_allocation_repository.dart';

class SubmitMachineAllocationsUseCase {
  final IMachineAllocationRepository _repository;

  SubmitMachineAllocationsUseCase(this._repository);

  Future<AllocationSubmitResult> execute({
    required String userID,
    required List<AllocationSubmitDetail> details,
    CancelToken? cancelToken,
  }) {
    return _repository.submitAllocationDetails(
      userID: userID,
      details: details,
      cancelToken: cancelToken,
    );
  }
}

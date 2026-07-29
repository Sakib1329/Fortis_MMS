import 'package:dio/dio.dart';

import '../../entities/machine_tracking_history.dart';
import '../../repositories/i_machine_allocation_repository.dart';

class GetTrackingHistoryUseCase {
  final IMachineAllocationRepository _repository;

  GetTrackingHistoryUseCase(this._repository);

  Future<List<MachineTrackingHistory>> execute({
    required String userID,
    required int machineID,
    CancelToken? cancelToken,
  }) {
    return _repository.getMachineTrackingHistory(
      userID: userID,
      machineID: machineID,
      cancelToken: cancelToken,
    );
  }
}

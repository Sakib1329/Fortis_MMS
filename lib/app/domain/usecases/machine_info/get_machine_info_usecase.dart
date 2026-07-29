import 'package:dio/dio.dart';

import '../../entities/machine_entity.dart';
import '../../repositories/i_machine_info_repository.dart';

class GetMachineInfoUseCase {
  final IMachineInfoRepository _repository;

  GetMachineInfoUseCase(this._repository);

  Future<MachineInfoData> execute({
    required int pageNo,
    required int pageSize,
    required String userID,
    required String searchField,
    required String searchVal,
    String sortField = '',
    String sortOrder = '',
    String spName = 'spMachineInformation',
    CancelToken? cancelToken,
  }) {
    return _repository.getMachineInfo(
      pageNo: pageNo,
      pageSize: pageSize,
      userID: userID,
      searchField: searchField,
      searchVal: searchVal,
      sortField: sortField,
      sortOrder: sortOrder,
      spName: spName,
      cancelToken: cancelToken,
    );
  }
}

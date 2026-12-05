import 'package:dio/dio.dart';

import '../entities/machine_entity.dart';

abstract class IMachineInfoRepository {
  Future<MachineInfoData> getMachineInfo({
    required int pageNo,
    required int pageSize,
    required String userID,
    required String searchField,
    required String searchVal,
    String sortField = '',
    String sortOrder = '',
    String spName = 'spMachineInformation',
    CancelToken? cancelToken,
  });

  Future<MachineEntity?> getMachineDetail({
    required int machineId,
    required String userID,
  });
}

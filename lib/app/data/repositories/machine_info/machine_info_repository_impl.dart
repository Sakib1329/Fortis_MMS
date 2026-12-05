import 'dart:convert';
import 'package:dio/dio.dart';

import '../../../core/base/base_repository.dart';
import '../../../core/network/network_info.dart';
import '../../../core/utils/app_logger.dart';
import '../../../domain/entities/machine_entity.dart';
import '../../../domain/repositories/i_machine_info_repository.dart';
import '../../datasources/remote/machine_info_remote_datasource.dart';
import '../../models/machine_info/machine_model.dart';

class MachineInfoRepositoryImpl extends BaseRepository
    implements IMachineInfoRepository {
  final MachineInfoRemoteDatasource _remoteDatasource;

  MachineInfoRepositoryImpl({
    required MachineInfoRemoteDatasource remoteDatasource,
    required NetworkInfo networkInfo,
  })  : _remoteDatasource = remoteDatasource,
        super(networkInfo);

  @override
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
  }) async {
    final response = await safeApiCall(
      () => _remoteDatasource.getMachineInfo(
        pageNo: pageNo,
        pageSize: pageSize,
        userID: userID,
        searchField: searchField,
        searchVal: searchVal,
        sortField: sortField,
        sortOrder: sortOrder,
        spName: spName,
        cancelToken: cancelToken,
      ),
    );
    return MachineInfoResponse.fromJson(response);
  }

  @override
  Future<MachineEntity?> getMachineDetail({
    required int machineId,
    required String userID,
  }) async {
    final response = await safeApiCall(
      () => _remoteDatasource.getMachineDetail(
        machineId: machineId,
        userID: userID,
      ),
    );
    const encoder = JsonEncoder.withIndent('  ');
    AppLogger.info('📱 [MachineInfoRepositoryImpl] Full raw API response:\n${encoder.convert(response)}');
    final table1 = response['Table1'] as List?;
    if (table1 != null && table1.isNotEmpty) {
      final first = Map<String, dynamic>.from(table1.first as Map);
      return MachineModel.fromJson(first);
    }
    return null;
  }
}

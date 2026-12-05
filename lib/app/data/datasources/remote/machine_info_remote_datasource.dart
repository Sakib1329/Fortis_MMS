import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';

abstract class MachineInfoRemoteDatasource {
  Future<Map<String, dynamic>> getMachineInfo({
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

  Future<Map<String, Object?>> getMachineDetail({
    required int machineId,
    required String userID,
  });
}

class MachineInfoRemoteDatasourceImpl
    implements MachineInfoRemoteDatasource {
  final ApiClient _apiClient;

  MachineInfoRemoteDatasourceImpl(this._apiClient);

  @override
  Future<Map<String, dynamic>> getMachineInfo({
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
    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.paginatedDataBySp,
      queryParameters: {
        'spName': spName,
        'section': 'PageLoad',
        'pageNo': pageNo,
        'pageSize': pageSize,
        'userID': userID,
        'searchField': searchField,
        'searchVal': searchVal,
        'sortField': sortField,
        'sortOrder': sortOrder,
      },
      cancelToken: cancelToken,
    );
    return response.data ?? {};
  }

  @override
  Future<Map<String, Object?>> getMachineDetail({
    required int machineId,
    required String userID,
  }) async {
    final formMap = <String, dynamic>{
      'spName': 'spMachineAllocation',
      'section': 'GetDetail',
      'master.MachineID': machineId.toString(),
      'master.MenuID': '260002',
      'master.UserID': userID,
      'master.UserDevice': 'Mobile App',
    };

    final response = await _apiClient.upload<Map<String, Object?>>(
      ApiEndpoints.crudSubmit,
      FormData.fromMap(formMap),
    );
    return Map<String, Object?>.from(response.data ?? {});
  }
}

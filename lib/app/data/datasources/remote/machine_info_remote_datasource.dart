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
}

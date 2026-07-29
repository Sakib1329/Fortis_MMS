import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../models/machine_allocation/allocation_search_request.dart';
import '../../models/machine_allocation/allocation_submit_payload.dart';

abstract class MachineAllocationRemoteDatasource {
  Future<Map<String, Object?>> searchMachines({
    required String userID,
    required AllocationSearchRequest filters,
    CancelToken? cancelToken,
  });

  Future<Map<String, Object?>> submitAllocationDetails({
    required String userID,
    required List<AllocationSubmitPayload> details,
    CancelToken? cancelToken,
  });

  Future<Map<String, Object?>> getMachineTrackingHistory({
    required String userID,
    required int machineID,
    CancelToken? cancelToken,
  });

  Future<Map<String, Object?>> searchTrackingMachines({
    required String userID,
    required int? companyMasterId,
    required int? machineTypeId,
    required int? machineCategoryId,
    required int? machineSubCategoryId,
    required int? machineStatusId,
    required int? locationId,
    String? machineSerialNo,
    CancelToken? cancelToken,
  });
}

class MachineAllocationRemoteDatasourceImpl implements MachineAllocationRemoteDatasource {
  final ApiClient _apiClient;

  MachineAllocationRemoteDatasourceImpl(this._apiClient);

  @override
  Future<Map<String, Object?>> searchMachines({
    required String userID,
    required AllocationSearchRequest filters,
    CancelToken? cancelToken,
  }) async {
    final formMap = <String, dynamic>{
      'master.MenuID': '260002',
      'master.UserID': userID,
      'master.UserDevice': 'Mobile App',
      'spName': 'spMachineAllocation',
      'section': 'GetSearchedData',
    };

    if (filters.companyMasterId != null) {
      formMap['master.CompanyMasterID'] = filters.companyMasterId.toString();
    }
    if (filters.machineTypeId != null) {
      formMap['master.MachineTypeID'] = filters.machineTypeId.toString();
    }
    if (filters.machineCategoryId != null) {
      formMap['master.MachineCategoryID'] = filters.machineCategoryId.toString();
    }
    if (filters.machineSubCategoryId != null) {
      formMap['master.MachineSubCategoryID'] =
          filters.machineSubCategoryId.toString();
    }
    if (filters.machineStatusId != null) {
      formMap['master.MachineStatusID'] = filters.machineStatusId.toString();
    }
    if (filters.locationId != null) {
      formMap['master.LocationID'] = filters.locationId.toString();
    }
    final serial = filters.machineSerialNo?.trim();
    if (serial != null && serial.isNotEmpty) {
      formMap['master.MachineSerialID'] = serial;
    }

    final response = await _apiClient.upload<Map<String, Object?>>(
      'api/MasterData/Crud/Submit',
      FormData.fromMap(formMap),
      cancelToken: cancelToken,
    );
    return Map<String, Object?>.from(response.data ?? {});
  }

  @override
  Future<Map<String, Object?>> submitAllocationDetails({
    required String userID,
    required List<AllocationSubmitPayload> details,
    CancelToken? cancelToken,
  }) async {
    final formMap = <String, dynamic>{
      'master.MenuID': '260002',
      'master.EntityState': '4',
      'master.UserID': userID,
      'master.UserDevice': 'Mobile App',
      'spName': 'spMachineAllocation',
      'section': 'InsertUpdateDelete',
    };

    for (var i = 0; i < details.length; i++) {
      final d = details[i];
      final day = d.allocationDate.day.toString().padLeft(2, '0');
      final month = _monthAbbrev(d.allocationDate.month);
      final year = d.allocationDate.year;
      formMap['detail[$i].MachineID'] = d.machineId.toString();
      formMap['detail[$i].LocationID'] = d.locationId.toString();
      formMap['detail[$i].AllocationDate'] = '$day-$month-$year';
      formMap['detail[$i].Remarks'] = d.remarks;
    }

    final response = await _apiClient.upload<Map<String, Object?>>(
      'api/MasterData/Crud/Submit',
      FormData.fromMap(formMap),
      cancelToken: cancelToken,
    );
    return Map<String, Object?>.from(response.data ?? {});
  }

  @override
  Future<Map<String, Object?>> getMachineTrackingHistory({
    required String userID,
    required int machineID,
    CancelToken? cancelToken,
  }) async {
    final formMap = <String, dynamic>{
      'master.MachineID': machineID.toString(),
      'master.MenuID': '260003',
      'master.UserID': userID,
      'master.UserDevice': 'Mobile App',
      'spName': 'spMachineTracking',
      'section': 'GetDetail',
    };

    final response = await _apiClient.upload<Map<String, Object?>>(
      'api/MasterData/Crud/Submit',
      FormData.fromMap(formMap),
      cancelToken: cancelToken,
    );
    return Map<String, Object?>.from(response.data ?? {});
  }

  @override
  Future<Map<String, Object?>> searchTrackingMachines({
    required String userID,
    required int? companyMasterId,
    required int? machineTypeId,
    required int? machineCategoryId,
    required int? machineSubCategoryId,
    required int? machineStatusId,
    required int? locationId,
    String? machineSerialNo,
    CancelToken? cancelToken,
  }) async {
    final formMap = <String, dynamic>{
      'master.MenuID': '260003',
      'master.UserID': userID,
      'master.UserDevice': 'Mobile App',
      'spName': 'spMachineTracking',
      'section': 'GetSearchedData',
    };

    if (companyMasterId != null) {
      formMap['master.CompanyMasterID'] = companyMasterId.toString();
    }
    if (machineTypeId != null) {
      formMap['master.MachineTypeID'] = machineTypeId.toString();
    }
    if (machineCategoryId != null) {
      formMap['master.MachineCategoryID'] = machineCategoryId.toString();
    }
    if (machineSubCategoryId != null) {
      formMap['master.MachineSubCategoryID'] = machineSubCategoryId.toString();
    }
    if (machineStatusId != null) {
      formMap['master.MachineStatusID'] = machineStatusId.toString();
    }
    if (locationId != null) {
      formMap['master.LocationID'] = locationId.toString();
    }
    final serial = machineSerialNo?.trim();
    if (serial != null && serial.isNotEmpty) {
      formMap['master.MachineSerialID'] = serial;
    }

    final response = await _apiClient.upload<Map<String, Object?>>(
      'api/MasterData/Crud/Submit',
      FormData.fromMap(formMap),
      cancelToken: cancelToken,
    );
    return Map<String, Object?>.from(response.data ?? {});
  }

  static String _monthAbbrev(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return months[month - 1];
  }
}

import 'package:dio/dio.dart';

import '../../../core/base/base_repository.dart';
import '../../../core/network/network_info.dart';
import '../../../domain/entities/allocation_filters.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
import '../../../domain/entities/machine_tracking_history.dart';
import '../../../domain/repositories/i_machine_allocation_repository.dart';
import '../../models/machine_allocation/allocation_search_request.dart';
import '../../models/machine_allocation/allocation_submit_payload.dart';
import '../../datasources/remote/machine_allocation_remote_datasource.dart';

class MachineAllocationRepositoryImpl extends BaseRepository
    implements IMachineAllocationRepository {
  final MachineAllocationRemoteDatasource _remoteDataSource;

  MachineAllocationRepositoryImpl(
    this._remoteDataSource,
    NetworkInfo networkInfo,
  ) : super(networkInfo);

  @override
  Future<List<ScannedMachineAllocation>> searchMachines({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  }) async {
    return safeApiCall(() async {
      final response = await _remoteDataSource.searchMachines(
        userID: userID,
        filters: AllocationSearchRequest.fromDomain(filters),
        cancelToken: cancelToken,
      );
      return _parseSearchTable1(response)
          .map((row) => ScannedMachineAllocation.fromJson(row))
          .toList();
    });
  }

  @override
  Future<AllocationSubmitResult> submitAllocationDetails({
    required String userID,
    required List<AllocationSubmitDetail> details,
    CancelToken? cancelToken,
  }) async {
    return safeApiCall(() async {
      final payloads = details
          .map(
            (d) => AllocationSubmitPayload(
              machineId: d.machineId,
              locationId: d.locationId,
              allocationDate: d.allocationDate,
              remarks: d.remarks,
            ),
          )
          .toList();
      final response = await _remoteDataSource.submitAllocationDetails(
        userID: userID,
        details: payloads,
        cancelToken: cancelToken,
      );
      return _parseSubmitResponse(response);
    });
  }

  @override
  Future<List<MachineTrackingHistory>> getMachineTrackingHistory({
    required String userID,
    required int machineID,
    CancelToken? cancelToken,
  }) async {
    return safeApiCall(() async {
      final response =
          await _remoteDataSource.getMachineTrackingHistory(
        userID: userID,
        machineID: machineID,
        cancelToken: cancelToken,
      );
      final table1 = response['Table1'] as List?;
      if (table1 == null || table1.isEmpty) return [];

      return table1
          .map((e) => MachineTrackingHistory.fromJson(
              Map<String, dynamic>.from(e as Map)))
          .toList();
    });
  }

  @override
  Future<List<ScannedMachineAllocation>> searchTrackingMachines({
    required String userID,
    required AllocationSearchFilters filters,
    CancelToken? cancelToken,
  }) async {
    return safeApiCall(() async {
      final response =
          await _remoteDataSource.searchTrackingMachines(
        userID: userID,
        companyMasterId: filters.companyMasterId,
        machineTypeId: filters.machineTypeId,
        machineCategoryId: filters.machineCategoryId,
        machineSubCategoryId: filters.machineSubCategoryId,
        machineStatusId: filters.machineStatusId,
        locationId: filters.locationId,
        machineSerialNo: filters.machineSerialNo,
        cancelToken: cancelToken,
      );
      return _parseSearchTable1(response)
          .map((row) => ScannedMachineAllocation.fromJson(row))
          .toList();
    });
  }

  // ── Private helpers ─────────────────────────────────────────────

  List<Map<String, Object?>> _parseSearchTable1(
    Map<String, Object?> response,
  ) {
    final table = response['Table'] as List?;
    if (table != null && table.isNotEmpty) {
      final first = Map<String, Object?>.from(table.first as Map);
      final err = first['err']?.toString() ?? '0';
      if (err != '0') {
        final msg = first['msg']?.toString() ?? '';
        throw Exception(
          msg.isNotEmpty ? msg : 'Validation error (code: $err)',
        );
      }
    }

    final table1 = response['Table1'] as List?;
    if (table1 == null || table1.isEmpty) return [];

    return table1
        .map((e) => Map<String, Object?>.from(e as Map))
        .toList();
  }

  AllocationSubmitResult _parseSubmitResponse(
    Map<String, Object?> response,
  ) {
    final table = response['Table'] as List?;
    if (table != null && table.isNotEmpty) {
      final row = Map<String, Object?>.from(table.first as Map);
      final err = row['err']?.toString() ?? '0';
      if (err != '0') {
        final msg = row['msg']?.toString() ?? '';
        return AllocationSubmitResult(
          success: false,
          message: msg.isNotEmpty ? msg : 'Error $err',
        );
      }
    }

    final table1 = response['Table1'] as List?;
    if (table1 != null && table1.isNotEmpty) {
      final row = Map<String, Object?>.from(table1.first as Map);
      final err = row['err']?.toString() ?? '0';
      final msg = row['msg']?.toString() ?? '';
      if (err != '0') {
        return AllocationSubmitResult(
          success: false,
          message: msg.isNotEmpty ? msg : 'Error $err',
        );
      }
      return AllocationSubmitResult(
        success: true,
        message: msg.isNotEmpty ? msg : 'Successfully Saved.',
      );
    }

    return const AllocationSubmitResult(
      success: false,
      message: 'No response from server',
    );
  }
}

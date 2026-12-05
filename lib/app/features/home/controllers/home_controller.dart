import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/storage/storage_service.dart';
import '../../../domain/entities/machine_entity.dart';
import '../../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import '../../../routes/app_routes.dart';

class HomeController extends BaseController {
  HomeController(this._useCase);

  final GetMachineInfoUseCase _useCase;

  final RxInt totalMachines = 0.obs;
  final RxInt activeMachines = 0.obs;
  final RxInt upcomingServicing = 0.obs;
  final RxInt upcomingLubricant = 0.obs;
  final RxBool isLoadingStats = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardStats();
  }

  Future<void> fetchDashboardStats() async {
    isLoadingStats.value = true;
    final userID =
        Get.find<StorageService>().getUser()?['userId']?.toString() ?? '';

    final response = await runAsync(
      () => _useCase.execute(
        pageNo: 1,
        pageSize: 10000,
        userID: userID,
        searchField: '',
        searchVal: '',
        spName: 'spMachineInformation',
        cancelToken: cancelToken,
      ),
      showLoading: false,
    );

    if (response != null) {
      // Use the API-provided TotalRecords for an accurate count
      totalMachines.value = response.totalRecords > 0
          ? response.totalRecords
          : response.machines.length;

      // Move heavy date-parsing computation off the main thread
      final stats = await compute(
        _computeStats,
        response.machines,
      );
      activeMachines.value = stats.active;
      upcomingServicing.value = stats.servicing;
      upcomingLubricant.value = stats.lubricant;
    }
    isLoadingStats.value = false;
  }

  /// Runs on an isolate — parses dates and computes counts off main thread.
  static _DashboardStats _computeStats(List<MachineEntity> machines) {
    int active = 0;
    int servicing = 0;
    int lubricant = 0;
    final now = DateTime.now();

    for (final m in machines) {
      if (m.isActive) active++;

      // Servicing
      DateTime? lastService =
          DateTime.tryParse(m.lastPreventiveServiceDate);
      if (lastService == null && m.purchaseOrRentedDate.isNotEmpty) {
        lastService = DateTime.tryParse(m.purchaseOrRentedDate);
      }
      if (lastService != null && m.preventiveScheduleDays > 0) {
        final next =
            lastService.add(Duration(days: m.preventiveScheduleDays));
        if (next.difference(now).inDays <= 30) servicing++;
      }

      // Lubricant
      DateTime? lastLube =
          DateTime.tryParse(m.lastPreventiveServiceDate);
      if (lastLube == null && m.purchaseOrRentedDate.isNotEmpty) {
        lastLube = DateTime.tryParse(m.purchaseOrRentedDate);
      }
      if (lastLube != null && m.lubricantFrequencyDays > 0) {
        final next =
            lastLube.add(Duration(days: m.lubricantFrequencyDays));
        if (next.difference(now).inDays <= 15) lubricant++;
      }
    }

    return _DashboardStats(
      total: machines.length,
      active: active,
      servicing: servicing,
      lubricant: lubricant,
    );
  }

  Future<void> logout() async {
    await AuthService.to.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}

class _DashboardStats {
  const _DashboardStats({
    required this.total,
    required this.active,
    required this.servicing,
    required this.lubricant,
  });

  final int total;
  final int active;
  final int servicing;
  final int lubricant;
}

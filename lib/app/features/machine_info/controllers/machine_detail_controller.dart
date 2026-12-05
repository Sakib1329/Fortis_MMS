import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_logger.dart';
import '../../../domain/entities/machine_entity.dart';
import '../../../domain/repositories/i_machine_info_repository.dart';

class MachineDetailController extends BaseController {
  final machine = Rxn<MachineEntity>();
  final isLoadingDetail = false.obs;

  late final IMachineInfoRepository _repository;

  @override
  void onInit() {
    super.onInit();
    _repository = Get.find<IMachineInfoRepository>();

    final args = Get.arguments;
    int? machineId;

    if (args is MachineEntity) {
      // Show the passed data immediately while we fetch fresh details.
      AppLogger.info('📱 [MachineDetailController] Loaded initial data passed via route arguments.');
      machine.value = args;
      machineId = args.machineId;
    } else if (args is int) {
      machineId = args;
    }

    if (machineId != null && machineId > 0) {
      _fetchMachineDetail(machineId);
    }
  }

  Future<void> _fetchMachineDetail(int machineId) async {
    final stopwatch = Stopwatch()..start();
    try {
      isLoadingDetail.value = true;
      AppLogger.info('🚀 [MachineDetailController] Starting background API fetch for machineId: $machineId...');
      final userId = AuthService.to.currentUser?.userId.toString() ?? '';
      final result = await _repository.getMachineDetail(
        machineId: machineId,
        userID: userId,
      );
      stopwatch.stop();

      if (result != null) {
        AppLogger.info('✅ [MachineDetailController] API fetch completed in ${stopwatch.elapsedMilliseconds} ms!');
        AppLogger.info('📦 [MachineDetailController] Fetched Machine Details: '
            'Code: ${result.machineCode}, Name: ${result.machineName}, Brand: ${result.brandName}, '
            'Type: ${result.machineTypeName}, Category: ${result.machineCategoryName}, '
            'StitchType: ${result.stitchTypeName}, Rate: ${result.rate}, '
            'PurchaseDate: ${result.purchaseOrRentedDate}, Location: ${result.locationName}');
        machine.value = result;
      } else {
        AppLogger.warning('⚠️ [MachineDetailController] API returned null/empty details in ${stopwatch.elapsedMilliseconds} ms.');
      }
    } catch (e) {
      stopwatch.stop();
      AppLogger.error('❌ [MachineDetailController] API failed after ${stopwatch.elapsedMilliseconds} ms: $e');
    } finally {
      isLoadingDetail.value = false;
    }
  }
}

import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';
import '../../machine_allocation/controllers/machine_allocation_controller.dart';

class MainController extends BaseController {
  final _selectedIndex = 0.obs;
  int get selectedIndex => _selectedIndex.value;

  void changeIndex(int index) {
    _selectedIndex.value = index;
    if (Get.isRegistered<MachineAllocationController>()) {
      final allocationController = Get.find<MachineAllocationController>();
      if (allocationController.isFabOpen.value) {
        allocationController.isFabOpen.value = false;
      }
    }
  }

  Future<void> logout() async {
    await AuthService.to.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}

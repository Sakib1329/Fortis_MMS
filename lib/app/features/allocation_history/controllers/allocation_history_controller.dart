import '../../../core/base/base_machine_list_controller.dart';

class AllocationHistoryController extends BaseMachineListController {
  AllocationHistoryController(super.useCase)
      : super(storedProcedureName: 'spMachineAllocation');
}

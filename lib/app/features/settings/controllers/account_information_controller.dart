import 'package:get/get.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../domain/entities/user_entity.dart';

class AccountInformationController extends BaseController {
  final user = Rxn<UserEntity>();

  @override
  void onInit() {
    super.onInit();
    user.value = AuthService.to.currentUser;
  }
}

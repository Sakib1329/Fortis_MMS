import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../domain/entities/user_entity.dart';

class ProfileController extends BaseController {
  UserEntity? get user => AuthService.to.currentUser;
}

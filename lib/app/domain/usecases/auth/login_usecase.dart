import '../../entities/user_entity.dart';
import '../../repositories/i_auth_repository.dart';

class LoginUseCase {
  final IAuthRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity> execute(String username, String password) {
    return _repository.login(username, password);
  }
}


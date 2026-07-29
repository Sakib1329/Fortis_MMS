import '../../repositories/i_auth_repository.dart';

class ChangePasswordUseCase {
  final IAuthRepository _repository;

  ChangePasswordUseCase(this._repository);

  Future<Map<String, dynamic>> execute({
    required String username,
    required String currentPassword,
    required String newPassword,
  }) {
    return _repository.changePassword(
      username: username,
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }
}

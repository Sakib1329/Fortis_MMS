import '../../repositories/i_auth_repository.dart';

class VerifyOtpAndCreatePasswordUseCase {
  final IAuthRepository _repository;

  VerifyOtpAndCreatePasswordUseCase(this._repository);

  Future<String> execute(String username, String otp, String password) {
    return _repository.verifyOtpAndCreatePassword(username, otp, password);
  }
}

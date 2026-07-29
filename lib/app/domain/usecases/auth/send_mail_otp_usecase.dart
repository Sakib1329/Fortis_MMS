import '../../repositories/i_auth_repository.dart';

class SendMailOtpUseCase {
  final IAuthRepository _repository;

  SendMailOtpUseCase(this._repository);

  Future<String> execute(String username) {
    return _repository.sendMailOtp(username);
  }
}

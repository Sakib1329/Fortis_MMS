import '../../repositories/i_auth_repository.dart';

class GetAppVersionUseCase {
  final IAuthRepository _repository;

  GetAppVersionUseCase(this._repository);

  Future<String> execute() => _repository.getAppVersion();
}

import '../../../core/error/app_error.dart';
import '../../../data/models/auth/app_version_model.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../core/base/base_repository.dart';
import '../../../core/network/network_info.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl extends BaseRepository implements IAuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  AuthRepositoryImpl({
    required AuthRemoteDatasource remoteDatasource,
    required NetworkInfo networkInfo,
  })  : _remoteDatasource = remoteDatasource,
        super(networkInfo);

  @override
  Future<UserEntity> login(String username, String password) async {
    final model = await safeApiCall(() => _remoteDatasource.login(username, password));
    if (model.status == false) {
      throw AppError.validation(model.error ?? 'Invalid Username or Password');
    }
    return model.toEntity();
  }

  @override
  Future<String> sendMailOtp(String username) {
    return safeApiCall(() => _remoteDatasource.sendMailOtp(username));
  }

  @override
  Future<String> verifyOtpAndCreatePassword(String username, String otp, String password) {
    return safeApiCall(() => _remoteDatasource.verifyOtpAndCreatePassword(username, otp, password));
  }

  @override
  Future<Map<String, dynamic>> changePassword({
    required String username,
    required String currentPassword,
    required String newPassword,
  }) {
    return safeApiCall(() => _remoteDatasource.changePassword(
          username: username,
          currentPassword: currentPassword,
          newPassword: newPassword,
        ));
  }

  @override
  Future<Map<String, dynamic>> getUserMenu(String userid, String mid) {
    return safeApiCall(() => _remoteDatasource.getUserMenu(userid, mid));
  }

  @override
  Future<String> getAppVersion() {
    return safeApiCall(() async {
      final rows = await _remoteDatasource.getAppVersion();
      return AppVersionModel.fromResponse(rows).version;
    });
  }
}

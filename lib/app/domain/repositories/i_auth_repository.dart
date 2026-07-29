import '../entities/user_entity.dart';

abstract class IAuthRepository {
  Future<UserEntity> login(String username, String password);
  Future<String> sendMailOtp(String username);
  Future<String> verifyOtpAndCreatePassword(String username, String otp, String password);
  Future<Map<String, dynamic>> changePassword({
    required String username,
    required String currentPassword,
    required String newPassword,
  });
  Future<Map<String, dynamic>> getUserMenu(String userid, String mid);
  Future<String> getAppVersion();
}

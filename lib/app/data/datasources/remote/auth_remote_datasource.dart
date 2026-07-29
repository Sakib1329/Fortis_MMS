import 'package:dio/dio.dart';
import '../../models/auth/login_response_model.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';

abstract class AuthRemoteDatasource {
  Future<LoginResponseModel> login(String username, String password);
  Future<String> sendMailOtp(String username);
  Future<String> verifyOtpAndCreatePassword(String username, String otp, String password);
  Future<Map<String, dynamic>> changePassword({
    required String username,
    required String currentPassword,
    required String newPassword,
  });
  Future<Map<String, dynamic>> getUserMenu(String userid, String mid);
  Future<Map<String, dynamic>> refreshToken(String accessToken, String refreshToken);
  Future<List<Object?>> getAppVersion();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final ApiClient _apiClient;

  AuthRemoteDatasourceImpl(this._apiClient);

  @override
  Future<LoginResponseModel> login(String username, String password) async {
    final formData = FormData.fromMap({
      'username': username,
      'password': password,
      'isPersistent': true,
    });
    final response = await _apiClient.upload<Map<String, dynamic>>(
      ApiEndpoints.login,
      formData,
    );
    return LoginResponseModel.fromJson(response.data ?? {});
  }

  @override
  Future<String> sendMailOtp(String username) async {
    final formData = FormData.fromMap({'username': username});
    final response = await _apiClient.dio.post<String>(
      ApiEndpoints.sendMailOtp,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        responseType: ResponseType.plain,
      ),
    );
    return response.data?.trim() ?? '';
  }

  @override
  Future<String> verifyOtpAndCreatePassword(
    String username,
    String otp,
    String password,
  ) async {
    final formData = FormData.fromMap({
      'username': username,
      'otp': otp,
      'password': password,
    });
    final response = await _apiClient.dio.post<String>(
      ApiEndpoints.createPassword,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        responseType: ResponseType.plain,
      ),
    );
    return response.data?.trim() ?? '';
  }

  @override
  Future<Map<String, dynamic>> changePassword({
    required String username,
    required String currentPassword,
    required String newPassword,
  }) async {
    final formData = FormData.fromMap({
      'Username': username,
      'Password': currentPassword,
      'NewPassword': newPassword,
      'ConfirmPassword': newPassword,
      'UserID': username,
    });
    final response = await _apiClient.upload<Map<String, dynamic>>(
      ApiEndpoints.changePassword,
      formData,
    );
    return response.data ?? {};
  }

  @override
  Future<Map<String, dynamic>> getUserMenu(String userid, String mid) async {
    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.userMenu,
      queryParameters: {
        'userid': userid,
        'mid': mid,
      },
    );
    return response.data ?? {};
  }

  @override
  Future<Map<String, dynamic>> refreshToken(String accessToken, String refreshToken) async {
    final formData = FormData.fromMap({
      'AccessToken': accessToken,
      'RefreshToken': refreshToken,
    });
    final response = await _apiClient.upload<Map<String, dynamic>>(
      ApiEndpoints.refreshToken,
      formData,
    );
    return response.data ?? {};
  }

  @override
  Future<List<Object?>> getAppVersion() async {
    final response = await _apiClient.post<List<Object?>>(
      ApiEndpoints.crudBySp,
      data: {
        'spName': 'spLogin',
        'section': 'CheckLogin',
      },
    );
    return response.data ?? [];
  }
}

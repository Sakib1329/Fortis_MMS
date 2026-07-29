import 'package:get/get.dart' hide FormData;
import 'package:dio/dio.dart';
import '../../domain/entities/user_entity.dart';
import '../storage/secure_storage.dart';
import '../storage/storage_service.dart';
import '../network/api_endpoints.dart';
import '../../config/app_config.dart';
import '../utils/app_logger.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final SecureStorage _secureStorage = Get.find();

  final RxBool isAuthenticated = false.obs;
  String? _accessToken;
  String? _refreshToken;
  UserEntity? _currentUser;

  Future<bool>? _refreshFuture;

  String? get accessToken => _accessToken;
  UserEntity? get currentUser => _currentUser;

  Future<AuthService> init() async {
    _accessToken = await _secureStorage.read(
      SecureStorage.accessTokenKey,
    );
    _refreshToken = await _secureStorage.read(
      SecureStorage.refreshTokenKey,
    );
    
    final userJson = Get.find<StorageService>().getUser();
    if (userJson != null) {
      try {
        _currentUser = UserEntity.fromJson(userJson);
      } catch (_) {}
    }
    
    isAuthenticated.value = _accessToken != null;
    return this;
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    await _secureStorage.write(
      SecureStorage.accessTokenKey,
      accessToken,
    );
    await _secureStorage.write(
      SecureStorage.refreshTokenKey,
      refreshToken,
    );
    isAuthenticated.value = true;
  }

  Future<void> saveUserSession(UserEntity user) async {
    _currentUser = user;
    await saveTokens(accessToken: user.token, refreshToken: user.refreshToken);
    Get.find<StorageService>().saveUser(user.toJson());
  }

  Future<bool> refreshToken() async {
    if (_refreshToken == null) return false;
    
    // If a refresh is already in progress, await the existing future
    if (_refreshFuture != null) {
      return _refreshFuture!;
    }
    
    // Create a new future
    _refreshFuture = _performTokenRefresh();
    
    try {
      final success = await _refreshFuture!;
      return success;
    } finally {
      _refreshFuture = null;
    }
  }

  Future<bool> _performTokenRefresh() async {
    try {
      final oldAccessToken = _accessToken;
      final oldRefreshToken = _refreshToken;
      if (oldAccessToken == null || oldRefreshToken == null) {
        return false;
      }
      
      // Use a new, clean Dio instance to bypass AuthInterceptor
      final dio = Dio();
      final url = '${AppConfig.instance.baseUrl}${ApiEndpoints.refreshToken}';
      
      final formData = FormData.fromMap({
        'AccessToken': oldAccessToken,
        'RefreshToken': oldRefreshToken,
      });

      final response = await dio.post<Map<String, dynamic>>(
        url,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data!;
        final status = data['Status'] as bool? ?? false;
        final token = data['Token'] as String?;
        final newRefreshToken = data['RefreshToken'] as String?;

        if (status && token != null && newRefreshToken != null) {
          // Save the new tokens
          await saveTokens(
            accessToken: token,
            refreshToken: newRefreshToken,
          );
          
          // Re-create and cache user session
          if (_currentUser != null) {
            final updatedUser = UserEntity(
              userId: _currentUser!.userId,
              username: _currentUser!.username,
              fullName: _currentUser!.fullName,
              designation: _currentUser!.designation,
              email: _currentUser!.email,
              mobile: _currentUser!.mobile,
              photoPath: _currentUser!.photoPath,
              employeeId: _currentUser!.employeeId,
              token: token,
              refreshToken: newRefreshToken,
              roleId: _currentUser!.roleId,
              roleName: _currentUser!.roleName,
              businessZoneId: _currentUser!.businessZoneId,
              businessZoneName: _currentUser!.businessZoneName,
            );
            _currentUser = updatedUser;
            Get.find<StorageService>().saveUser(updatedUser.toJson());
          }
          return true;
        }
      }
      return false;
    } catch (e) {
      AppLogger.error('Error during token refresh: $e');
      return false;
    }
  }

  Future<void> logout() async {
    _accessToken = null;
    _refreshToken = null;
    _currentUser = null;

    // Always clear tokens
    await _secureStorage.delete(SecureStorage.accessTokenKey);
    await _secureStorage.delete(SecureStorage.refreshTokenKey);
    await Get.find<StorageService>().removeUser();

    // Only clear saved credentials if Remember Me is off
    if (!Get.find<StorageService>().getRememberMe()) {
      await _secureStorage.clearCredentials();
    }

    isAuthenticated.value = false;
  }
}


import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );

  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<void> deleteAll() => _storage.deleteAll();

  // Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String biometricKey = 'biometric_enabled';
  static const String savedUsernameKey = 'saved_username';
  static const String savedPasswordKey = 'saved_password';

  // Credential helpers (encrypted)
  Future<void> saveUsername(String value) =>
      write(savedUsernameKey, value);

  Future<String?> getUsername() => read(savedUsernameKey);

  Future<void> savePassword(String value) =>
      write(savedPasswordKey, value);

  Future<String?> getPassword() => read(savedPasswordKey);

  Future<void> clearCredentials() async {
    await delete(savedUsernameKey);
    await delete(savedPasswordKey);
  }
}

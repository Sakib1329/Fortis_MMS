import 'package:get_storage/get_storage.dart';

class StorageService {
  static final StorageService _instance = StorageService._();
  static StorageService get instance => _instance;

  final GetStorage _box = GetStorage();

  StorageService._();

  void write<T>(String key, T value) => _box.write(key, value);

  T? read<T>(String key) => _box.read<T>(key);

  T readWithDefault<T>(String key, T defaultValue) =>
      _box.read<T>(key) ?? defaultValue;

  Future<void> remove(String key) => _box.remove(key);

  Future<void> erase() => _box.erase();

  bool hasData(String key) => _box.hasData(key);

  // Storage keys
  static const String themeKey = 'theme_mode';
  static const String localeKey = 'locale';
  static const String onboardingKey = 'onboarding_complete';
  static const String userKey = 'cached_user';
  static const String rememberMeKey = 'remember_me';

  // Helper methods
  void saveUser(Map<String, dynamic> userJson) => write(userKey, userJson);
  Map<String, dynamic>? getUser() => read<Map<String, dynamic>>(userKey);
  Future<void> removeUser() => remove(userKey);

  void setRememberMe(bool value) => write(rememberMeKey, value);
  bool getRememberMe() => readWithDefault<bool>(rememberMeKey, false);
}


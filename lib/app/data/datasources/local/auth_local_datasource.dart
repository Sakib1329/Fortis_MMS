import '../../../core/storage/storage_service.dart';

abstract class AuthLocalDatasource {
  Future<void> cacheUser(Map<String, dynamic> user);
  Map<String, dynamic>? getCachedUser();
  Future<void> clearUser();
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  AuthLocalDatasourceImpl(this._storage);

  final StorageService _storage;

  @override
  Future<void> cacheUser(Map<String, dynamic> user) async {
    _storage.write(StorageService.userKey, user);
  }

  @override
  Map<String, dynamic>? getCachedUser() {
    return _storage.read<Map<String, dynamic>>(StorageService.userKey);
  }

  @override
  Future<void> clearUser() async {
    await _storage.remove(StorageService.userKey);
  }
}

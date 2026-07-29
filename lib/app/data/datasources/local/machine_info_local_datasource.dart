import '../../../core/storage/storage_service.dart';

abstract class MachineInfoLocalDatasource {
  Future<void> cacheFilterOptions(Map<String, dynamic> options);
  Map<String, dynamic>? getCachedFilterOptions();
}

class MachineInfoLocalDatasourceImpl implements MachineInfoLocalDatasource {
  static const _cacheKey = 'machine_info_filter_options';

  @override
  Future<void> cacheFilterOptions(Map<String, dynamic> options) async {
    StorageService.instance.write(_cacheKey, options);
  }

  @override
  Map<String, dynamic>? getCachedFilterOptions() {
    return StorageService.instance.read<Map<String, dynamic>>(_cacheKey);
  }
}

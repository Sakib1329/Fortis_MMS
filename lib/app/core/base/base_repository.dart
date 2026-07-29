import 'package:dio/dio.dart';
import '../error/app_error.dart';
import '../error/error_handler.dart';
import '../network/network_info.dart';
import '../utils/app_logger.dart';

abstract class BaseRepository {
  final NetworkInfo networkInfo;

  BaseRepository(this.networkInfo);

  /// Cache-first strategy: return cached data immediately,
  /// then fetch fresh data in background
  Future<T> cacheFirst<T>({
    required Future<T> Function() fromCache,
    required Future<T> Function() fromRemote,
    required Future<void> Function(T) saveToCache,
    bool Function(T)? cacheIsStale,
  }) async {
    T? cached;
    try {
      cached = await fromCache();
    } catch (_) {}

    final isStale = cacheIsStale != null && cached != null
        ? cacheIsStale(cached)
        : cached == null;

    if (cached != null && !isStale) return cached;

    if (!await networkInfo.isConnected) {
      if (cached != null) return cached;
      throw AppError.network(
        'No internet connection and no cached data.',
      );
    }

    try {
      final fresh = await fromRemote();
      await saveToCache(fresh);
      return fresh;
    } catch (e, st) {
      if (cached != null) {
        AppLogger.warning('Remote failed, serving stale cache: $e');
        return cached;
      }
      throw ErrorHandler.handle(e, st);
    }
  }

  /// Safe API call with unified error mapping
  Future<T> safeApiCall<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e, st) {
      throw ErrorHandler.handle(e, st);
    } catch (e, st) {
      throw AppError.unknown(e.toString(), st);
    }
  }
}

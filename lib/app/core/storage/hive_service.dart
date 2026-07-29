import 'package:hive_flutter/hive_flutter.dart';
import '../utils/app_logger.dart';

/// Hive wrapper for storing complex objects locally.
class HiveService {
  static bool _initialized = false;

  /// Initialize Hive — call once in main.dart
  static Future<void> init() async {
    if (_initialized) return;
    await Hive.initFlutter();
    _initialized = true;
    AppLogger.info('Hive initialized');
  }

  /// Open a typed box
  static Future<Box<T>> openBox<T>(String name) async {
    if (Hive.isBoxOpen(name)) return Hive.box<T>(name);
    return Hive.openBox<T>(name);
  }

  /// Close a specific box
  static Future<void> closeBox(String name) async {
    if (Hive.isBoxOpen(name)) {
      await Hive.box(name).close();
    }
  }

  /// Close all open boxes
  static Future<void> closeAll() async {
    await Hive.close();
  }

  /// Delete a box from disk
  static Future<void> deleteBox(String name) async {
    await Hive.deleteBoxFromDisk(name);
  }
}

import 'package:flutter/foundation.dart';

class IsolateUtils {
  /// Simple compute wrapper — use for single tasks
  static Future<R> run<Q, R>(
    ComputeCallback<Q, R> callback,
    Q message,
  ) =>
      compute(callback, message);
}

import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Thin logging wrapper.
///
/// WHY a wrapper: keeps `print`/`dart:developer` calls out of feature code and
/// gives us one place to later route logs to a backend (Crashlytics, Sentry).
/// Uses `dart:developer.log` (not `print`) so we don't trip `avoid_print` and
/// logging is a no-op in release builds.
abstract final class AppLogger {
  const AppLogger._();

  static void debug(String message) {
    if (kDebugMode) developer.log(message, name: 'DEBUG');
  }

  static void info(String message) {
    if (kDebugMode) developer.log(message, name: 'INFO');
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      developer.log(message, name: 'ERROR', error: error, stackTrace: stackTrace);
    }
  }
}

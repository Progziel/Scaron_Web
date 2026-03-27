import 'dart:developer';
import 'package:flutter/foundation.dart';

class AppLogger {
  static void debug(Object? message, {String tag = 'DEBUG'}) {
    if (kDebugMode) {
      log('[$tag] $message');
    }
  }

  static void success(Object? message, {String tag = 'SUCCESS'}) {
    if (kDebugMode) {
      log('[$tag] ✅ $message');
    }
  }

  static void error(Object? message, {String tag = 'ERROR'}) {
    if (kDebugMode) {
      log('[$tag] ❌ $message');
    }
  }

  static void info(Object? message, {String tag = 'INFO'}) {
    if (kDebugMode) {
      log('[$tag] ℹ️ $message');
    }
  }

  static void warning(Object? message, {String tag = 'WARN'}) {
    if (kDebugMode) {
      log('[$tag] ⚠️ $message');
    }
  }
}

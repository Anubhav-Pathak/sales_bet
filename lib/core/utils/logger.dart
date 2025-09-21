import 'package:flutter/foundation.dart';

enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal,
}

class Logger {
  static const String _appName = 'NextEraSalesBet';
  static LogLevel _minLevel = kDebugMode ? LogLevel.debug : LogLevel.info;
  
  // Set minimum log level (useful for production)
  static void setMinLevel(LogLevel level) {
    _minLevel = level;
  }
  
  // Check if we should log at this level
  static bool _shouldLog(LogLevel level) {
    return level.index >= _minLevel.index;
  }
  
  // Format log message with timestamp and level
  static String _formatMessage(LogLevel level, String message, [String? tag]) {
    final timestamp = DateTime.now().toIso8601String();
    final levelStr = level.name.toUpperCase().padRight(7);
    final tagStr = tag != null ? '[$tag] ' : '';
    return '[$timestamp] $levelStr $_appName: $tagStr$message';
  }
  
  // Core logging method
  static void _log(LogLevel level, String message, [String? tag, Object? error, StackTrace? stackTrace]) {
    if (!_shouldLog(level)) return;
    
    final formattedMessage = _formatMessage(level, message, tag);
    
    switch (level) {
      case LogLevel.debug:
        debugPrint('🔍 $formattedMessage');
        break;
      case LogLevel.info:
        debugPrint('ℹ️ $formattedMessage');
        break;
      case LogLevel.warning:
        debugPrint('⚠️ $formattedMessage');
        break;
      case LogLevel.error:
        debugPrint('❌ $formattedMessage');
        if (error != null) {
          debugPrint('   Error: $error');
        }
        if (stackTrace != null) {
          debugPrint('   StackTrace: $stackTrace');
        }
        break;
      case LogLevel.fatal:
        debugPrint('💀 $formattedMessage');
        if (error != null) {
          debugPrint('   Error: $error');
        }
        if (stackTrace != null) {
          debugPrint('   StackTrace: $stackTrace');
        }
        break;
    }
  }
  
  // Public logging methods
  static void debug(String message, [String? tag]) {
    _log(LogLevel.debug, message, tag);
  }
  
  static void info(String message, [String? tag]) {
    _log(LogLevel.info, message, tag);
  }
  
  static void warning(String message, [String? tag]) {
    _log(LogLevel.warning, message, tag);
  }
  
  static void error(String message, [String? tag, Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.error, message, tag, error, stackTrace);
  }
  
  static void fatal(String message, [String? tag, Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.fatal, message, tag, error, stackTrace);
  }
  
  // Convenience methods for common use cases
  static void auth(String message) => info(message, 'AUTH');
  static void authError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'AUTH', error, stackTrace);
  
  static void firebase(String message) => info(message, 'FIREBASE');
  static void firebaseError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'FIREBASE', error, stackTrace);
  
  static void network(String message) => info(message, 'NETWORK');
  static void networkError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'NETWORK', error, stackTrace);
  
  static void database(String message) => info(message, 'DATABASE');
  static void databaseError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'DATABASE', error, stackTrace);
  
  static void ui(String message) => debug(message, 'UI');
  static void uiError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'UI', error, stackTrace);
  
  static void bloc(String message) => debug(message, 'BLOC');
  static void blocError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'BLOC', error, stackTrace);
  
  static void stream(String message) => debug(message, 'STREAM');
  static void streamError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'STREAM', error, stackTrace);
  
  static void init(String message) => info(message, 'INIT');
  static void initError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'INIT', error, stackTrace);
  
  // Performance logging
  static void performance(String message) => debug(message, 'PERF');
  
  // Security logging
  static void security(String message) => warning(message, 'SECURITY');
  static void securityError(String message, [Object? error, StackTrace? stackTrace]) => 
      _log(LogLevel.error, message, 'SECURITY', error, stackTrace);
  
  // Method entry/exit logging
  static void methodEntry(String methodName, [Map<String, dynamic>? parameters]) {
    final params = parameters != null ? ' with params: $parameters' : '';
    debug('Entering $methodName$params', 'METHOD');
  }
  
  static void methodExit(String methodName, [dynamic result]) {
    final resultStr = result != null ? ' with result: $result' : '';
    debug('Exiting $methodName$resultStr', 'METHOD');
  }
  
  // Timing utilities
  static DateTime? _startTime;
  static void startTimer(String operation) {
    _startTime = DateTime.now();
    debug('Started timer for: $operation', 'TIMER');
  }
  
  static void endTimer(String operation) {
    if (_startTime != null) {
      final duration = DateTime.now().difference(_startTime!);
      debug('Completed $operation in ${duration.inMilliseconds}ms', 'TIMER');
      _startTime = null;
    }
  }
  
  // Conditional logging
  static void debugIf(bool condition, String message, [String? tag]) {
    if (condition) debug(message, tag);
  }
  
  static void infoIf(bool condition, String message, [String? tag]) {
    if (condition) info(message, tag);
  }
  
  static void warningIf(bool condition, String message, [String? tag]) {
    if (condition) warning(message, tag);
  }
  
  static void errorIf(bool condition, String message, [String? tag, Object? error, StackTrace? stackTrace]) {
    if (condition) _log(LogLevel.error, message, tag, error, stackTrace);
  }
}

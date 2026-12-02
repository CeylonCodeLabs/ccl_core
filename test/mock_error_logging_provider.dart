import 'package:ccl_core/ccl_core.dart';
import 'package:talker_flutter/talker_flutter.dart';

class MockErrorLoggingProvider implements ErrorLoggingProvider {
  int logCalledCount = 0;
  int recordErrorCalledCount = 0;
  int setUserIdentifierCalledCount = 0;
  int setCustomKeyCalledCount = 0;
  LogLevel? lastLogLevel;
  dynamic lastException;
  StackTrace? lastStackTrace;

  @override
  Future<void> log(String message, {LogLevel level = LogLevel.info}) async {
    logCalledCount++;
    lastLogLevel = level;
  }

  @override
  Future<void> recordError(dynamic exception, StackTrace? stack,
      {bool fatal = false, LogLevel level = LogLevel.error}) async {
    recordErrorCalledCount++;
    lastException = exception;
    lastStackTrace = stack;
    lastLogLevel = level;
  }

  @override
  Future<void> setUserIdentifier(String identifier) async {
    setUserIdentifierCalledCount++;
  }

  @override
  Future<void> setCustomKey(String key, Object value) async {
    setCustomKeyCalledCount++;
  }
}

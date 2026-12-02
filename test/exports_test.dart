import 'package:ccl_core/ccl_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker_flutter/talker_flutter.dart';

class _TestProvider implements ErrorLoggingProvider {
  @override
  Future<void> log(String message, {LogLevel level = LogLevel.info}) async {}

  @override
  Future<void> recordError(dynamic exception, StackTrace? stack,
      {bool fatal = false, LogLevel level = LogLevel.error}) async {}

  @override
  Future<void> setCustomKey(String key, Object value) async {}

  @override
  Future<void> setUserIdentifier(String identifier) async {}
}

void main() {
  test('ccl_core barrel exports Log public API types', () {
    const settings = DioLoggerSettings();
    final provider = _TestProvider();
    expect(settings, isA<DioLoggerSettings>());
    expect(provider, isA<ErrorLoggingProvider>());
    expect(DioLogInterceptor, isNotNull);
  });
}

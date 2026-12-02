import 'dart:developer' as developer;
import 'dart:isolate';

// shortcut: googleapis/logging/v2.dart is deprecated in googleapis 19; migrate to google_cloud_logging_v2 when updating GCP logging API.
// ignore: deprecated_member_use
import 'package:googleapis/logging/v2.dart' show LoggingApi;
import 'package:googleapis_auth/auth_io.dart';

/// Creates an authenticated [AuthClient] from service account JSON on IO platforms.
Future<AuthClient?> createServiceAccountClient(
  Map<String, dynamic>? googleServiceJson,
) async {
  if (googleServiceJson == null) return null;

  try {
    final credentials = ServiceAccountCredentials.fromJson(googleServiceJson);
    return await clientViaServiceAccount(
      credentials,
      [LoggingApi.loggingWriteScope],
    );
  } catch (e, s) {
    developer.log(
      'Failed to create Google Auth Client from service account JSON. '
      'Google Cloud Logging might not be available.',
      name: 'Log.createServiceAccountClient',
      error: e,
      stackTrace: s,
      level: 1000,
    );
    return null;
  }
}

/// Registers an isolate error listener on IO platforms, safely converting string stack traces.
void registerIsolateErrorListener(
  void Function(Object error, StackTrace? stack) onError,
) {
  Isolate.current.addErrorListener(
    RawReceivePort((dynamic pair) {
      if (pair is List && pair.isNotEmpty) {
        final Object error = pair.first ?? 'Unknown isolate error';
        final rawStack = pair.length > 1 ? pair[1] : null;
        final StackTrace? stack = rawStack is StackTrace
            ? rawStack
            : rawStack is String
                ? StackTrace.fromString(rawStack)
                : null;
        onError(error, stack);
      }
    }).sendPort,
  );
}

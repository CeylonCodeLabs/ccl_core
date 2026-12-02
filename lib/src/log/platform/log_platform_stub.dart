import 'package:googleapis_auth/googleapis_auth.dart';

/// Web/non-IO stub: client-side service account keys are unsupported and unsafe on Web.
Future<AuthClient?> createServiceAccountClient(
  Map<String, dynamic>? googleServiceJson,
) async =>
    null;

/// Web/non-IO stub: Dart isolates are not supported on Web.
void registerIsolateErrorListener(
  void Function(Object error, StackTrace? stack) onError,
) {}

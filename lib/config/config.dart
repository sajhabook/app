import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, kReleaseMode, TargetPlatform;

/// Trims trailing slashes so Dio base URL stays consistent.
String _normalizeBaseUrl(String url) {
  return url.replaceFirst(RegExp(r'/+$'), '');
}

/// Base URL for the SajhaBook API.
///
/// Override at build/run time:
/// ```sh
/// flutter run --dart-define=API_BASE_URL=https://api.sajhabook.com
/// ```
String get kApiBaseUrl {
  const override = String.fromEnvironment('API_BASE_URL', defaultValue: '');
  if (override.isNotEmpty) {
    final normalized = _normalizeBaseUrl(override.trim());
    final uri = Uri.tryParse(normalized);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      throw StateError('API_BASE_URL must be an absolute http(s) URL.');
    }
    if (kReleaseMode && uri.scheme != 'https') {
      throw StateError('Release builds require an HTTPS API_BASE_URL.');
    }
    return normalized;
  }
  if (kReleaseMode) {
    throw StateError(
      'API_BASE_URL is required for release builds. Pass '
      '--dart-define=API_BASE_URL=https://api.example.com.',
    );
  }
  if (kIsWeb) return 'http://127.0.0.1:4000';
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return 'http://10.0.2.2:4000';
    case TargetPlatform.iOS:
      return 'http://127.0.0.1:4000';
    default:
      return 'http://127.0.0.1:4000';
  }
}

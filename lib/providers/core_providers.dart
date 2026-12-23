import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/config.dart';
import '../services/api_client.dart';
import '../services/local_cache.dart';

/// Injected from [main] via [ProviderScope.overrides].
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError(
    'Override sharedPreferencesProvider in main() after SharedPreferences.getInstance().',
  );
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final apiClientProvider = Provider<SajhaBookApi>((ref) {
  return SajhaBookApi(baseUrl: kApiBaseUrl);
});

final localCacheProvider = Provider<LocalCacheService>((ref) {
  return LocalCacheService(ref.watch(sharedPreferencesProvider));
});

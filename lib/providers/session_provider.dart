import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_models.dart';
import '../models/business_models.dart';
import '../services/api_client.dart';
import '../services/local_cache.dart';
import 'core_providers.dart';

class SessionNotifier extends StateNotifier<AuthSession?> {
  SessionNotifier(this._api, this._prefs, this._secureStorage) : super(null) {
    _api.onUnauthorized = signOut;
    unawaited(_restoreSession());
  }

  final SajhaBookApi _api;
  final SharedPreferences _prefs;
  final FlutterSecureStorage _secureStorage;

  static const String _kAccessToken = 'sajhabook_access_token';
  static const String _kUserId = 'sajhabook_user_id';
  static const String _kPhone = 'sajhabook_user_phone';
  static const String _kFullName = 'sajhabook_user_name';
  static const String _kEmail = 'sajhabook_user_email';
  static const String _kActiveSalonId = 'sajhabook_active_salon_id';

  Future<void> _restoreSession() async {
    final token = (await _secureStorage.read(key: _kAccessToken) ?? '').trim();
    final userId = (_prefs.getString(_kUserId) ?? '').trim();
    final phone = (_prefs.getString(_kPhone) ?? '').trim();
    if (token.isEmpty || userId.isEmpty) return;

    _api.accessToken = token;
    state = AuthSession(
      accessToken: token,
      userId: userId,
      phone: phone.isEmpty ? userId : phone,
      fullName: (_prefs.getString(_kFullName) ?? '').trim(),
      email: (_prefs.getString(_kEmail) ?? '').trim(),
      activeSalonId: _prefs.getString(_kActiveSalonId),
    );
  }

  void _persistSession(AuthSession session) {
    unawaited(
      _secureStorage.write(key: _kAccessToken, value: session.accessToken),
    );
    unawaited(_prefs.setString(_kUserId, session.userId));
    unawaited(_prefs.setString(_kPhone, session.phone));
    unawaited(_prefs.setString(_kFullName, session.fullName));
    unawaited(_prefs.setString(_kEmail, session.email));
    if (session.activeSalonId != null && session.activeSalonId!.isNotEmpty) {
      unawaited(_prefs.setString(_kActiveSalonId, session.activeSalonId!));
    } else {
      unawaited(_prefs.remove(_kActiveSalonId));
    }
  }

  void _clearPersistedSession() {
    unawaited(_secureStorage.delete(key: _kAccessToken));
    unawaited(_prefs.remove(_kUserId));
    unawaited(_prefs.remove(_kPhone));
    unawaited(_prefs.remove(_kFullName));
    unawaited(_prefs.remove(_kEmail));
    unawaited(_prefs.remove(_kActiveSalonId));
  }

  void _applyAuthResult(Map<String, dynamic> result, String fallbackIdentifier) {
    final token = (result['token'] ?? result['accessToken'] ?? '').toString();
    final userMap = result['user'] is Map
        ? Map<String, dynamic>.from(result['user'] as Map)
        : <String, dynamic>{};
    final userId = (userMap['id'] ?? '').toString();
    if (token.isEmpty || userId.isEmpty) {
      throw StateError('Invalid authentication response');
    }
    _api.accessToken = token;
    final defaultSalonId =
        (userMap['defaultSalonId'] ?? '').toString().trim();
    final session = AuthSession(
      accessToken: token,
      userId: userId,
      phone: (userMap['phone'] ?? fallbackIdentifier).toString(),
      fullName: (userMap['fullName'] ?? '').toString(),
      email: (userMap['email'] ?? '').toString(),
      activeSalonId: defaultSalonId.isEmpty ? null : defaultSalonId,
    );
    state = session;
    _persistSession(session);
  }

  Future<void> signIn({
    required String identifier,
    required String password,
  }) async {
    final result = await _api.login(
      identifier: identifier,
      password: password,
    );
    _applyAuthResult(result, identifier);
  }

  Future<void> register({
    required String fullName,
    required String phone,
    required String password,
    String? email,
  }) async {
    final result = await _api.register(
      fullName: fullName,
      phone: phone,
      password: password,
      email: email,
    );
    _applyAuthResult(result, phone);
  }

  void setActiveSalon(String salonId) {
    final current = state;
    if (current == null) return;
    final updated = current.copyWith(activeSalonId: salonId);
    state = updated;
    _persistSession(updated);
  }

  void signOut() {
    _api.accessToken = null;
    state = null;
    _clearPersistedSession();
    unawaited(LocalCacheService(_prefs).clearUserCache());
  }
}

final sessionProvider =
    StateNotifierProvider<SessionNotifier, AuthSession?>((ref) {
  return SessionNotifier(
    ref.watch(apiClientProvider),
    ref.watch(sharedPreferencesProvider),
    ref.watch(secureStorageProvider),
  );
});

final activeSalonProvider = FutureProvider<Salon?>((ref) async {
  final session = ref.watch(sessionProvider);
  final activeId = session?.activeSalonId;
  if (session == null || activeId == null || activeId.isEmpty) {
    return null;
  }
  final salons = await ref.watch(apiClientProvider).fetchSalons();
  for (final salon in salons) {
    if (salon.id == activeId) return salon;
  }
  return salons.isNotEmpty ? salons.first : null;
});

final activeCurrencyProvider = Provider<String>((ref) {
  final salon = ref.watch(activeSalonProvider).valueOrNull;
  return salon?.currency ?? 'NPR';
});

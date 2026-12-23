import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences-backed TTL cache for user profile, workspace, and lists.
class LocalCacheService {
  LocalCacheService(this._prefs);

  final SharedPreferences _prefs;

  static const String userPrefix = 'cache_user_';
  static const String appPrefix = 'cache_app_';

  static const String keyProfile = '${userPrefix}profile';
  static const String keyMemberships = '${userPrefix}memberships';
  static const String keyAppointments = '${userPrefix}appointments';
  static const String keyCustomers = '${userPrefix}customers';
  static const String keyInvoices = '${userPrefix}invoices';

  Map<String, dynamic>? _readEnvelope(
    String key, {
    Duration? maxAge,
    bool allowStale = false,
  }) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      final env = Map<String, dynamic>.from(decoded);
      if (!allowStale && maxAge != null) {
        final ts = (env['ts'] as num?)?.toInt();
        if (ts == null) return null;
        final ageMs = DateTime.now().millisecondsSinceEpoch - ts;
        if (ageMs > maxAge.inMilliseconds) return null;
      }
      return env;
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeEnvelope(String key, Object? data) async {
    final encoded = jsonEncode(<String, dynamic>{
      'ts': DateTime.now().millisecondsSinceEpoch,
      'data': data,
    });
    await _prefs.setString(key, encoded);
  }

  Map<String, dynamic>? getMap(
    String key, {
    Duration? maxAge,
    bool allowStale = false,
  }) {
    final env = _readEnvelope(key, maxAge: maxAge, allowStale: allowStale);
    final data = env?['data'];
    if (data is Map) return Map<String, dynamic>.from(data);
    return null;
  }

  Future<void> setMap(String key, Map<String, dynamic> value) =>
      _writeEnvelope(key, value);

  List<dynamic>? getList(
    String key, {
    Duration? maxAge,
    bool allowStale = false,
  }) {
    final env = _readEnvelope(key, maxAge: maxAge, allowStale: allowStale);
    final data = env?['data'];
    if (data is List) return List<dynamic>.from(data);
    return null;
  }

  Future<void> setList(String key, List<dynamic> value) =>
      _writeEnvelope(key, value);

  Future<void> clearUserCache() async {
    final keys = _prefs
        .getKeys()
        .where((key) => key.startsWith(userPrefix))
        .toList(growable: false);
    for (final key in keys) {
      await _prefs.remove(key);
    }
  }
}

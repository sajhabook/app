part of '../api_client.dart';

mixin _AuthApi on _SajhaBookApiBase {
  Future<Map<String, dynamic>> login({
    required String identifier,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/auth/login',
      data: <String, dynamic>{
        'identifier': identifier,
        'password': password,
      },
    );
    return Map<String, dynamic>.from(response.data ?? const <String, dynamic>{});
  }

  Future<Map<String, dynamic>> register({
    required String fullName,
    required String phone,
    required String password,
    String? email,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/auth/register',
      data: <String, dynamic>{
        'fullName': fullName,
        'phone': phone,
        'password': password,
        if (email != null && email.trim().isNotEmpty) 'email': email.trim(),
      },
    );
    return Map<String, dynamic>.from(response.data ?? const <String, dynamic>{});
  }

  Future<UserProfile> fetchMe() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/auth/me',
      options: _authOptions,
    );
    final raw = response.data?['user'];
    if (raw is Map) {
      return UserProfile.fromJson(Map<String, dynamic>.from(raw));
    }
    throw StateError('Invalid /api/auth/me response');
  }

  Future<List<UserMembership>> fetchMemberships() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/auth/memberships',
      options: _authOptions,
    );
    final raw = response.data?['memberships'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => UserMembership.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const <UserMembership>[];
  }
}

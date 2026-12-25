part of '../api_client.dart';

mixin _SalonApi on _SajhaBookApiBase {
  Future<List<Salon>> fetchSalons() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses',
      options: _authOptions,
    );
    final raw = response.data?['salons'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => Salon.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const <Salon>[];
  }

  Future<Map<String, dynamic>> fetchWorkspace(String salonId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses/$salonId/workspace',
      options: _authOptions,
    );
    return Map<String, dynamic>.from(response.data ?? const <String, dynamic>{});
  }

  Future<Map<String, dynamic>> fetchAnalytics(String salonId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses/$salonId/analytics',
      options: _authOptions,
    );
    return Map<String, dynamic>.from(response.data ?? const <String, dynamic>{});
  }
}

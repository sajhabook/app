part of '../api_client.dart';

mixin _BookingsApi on _SajhaBookApiBase {
  Future<List<Appointment>> fetchAppointments(String salonId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses/$salonId/appointments',
      options: _authOptions,
    );
    final raw = response.data?['appointments'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => Appointment.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const <Appointment>[];
  }

  Future<Appointment> createAppointment(
    String salonId,
    CreateAppointmentPayload payload,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/businesses/$salonId/appointments',
      data: payload.toJson(),
      options: _authOptions,
    );
    final raw = response.data?['appointment'];
    if (raw is Map) {
      return Appointment.fromJson(Map<String, dynamic>.from(raw));
    }
    throw StateError('Invalid appointment response');
  }

  Future<void> updateAppointmentStatus({
    required String salonId,
    required String appointmentId,
    required String status,
  }) async {
    await _dio.patch<void>(
      '/api/businesses/$salonId/appointments/$appointmentId/status',
      data: <String, dynamic>{'status': status},
      options: _authOptions,
    );
  }

  Future<List<Customer>> fetchCustomers(String salonId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses/$salonId/customers',
      options: _authOptions,
    );
    final raw = response.data?['customers'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => Customer.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const <Customer>[];
  }
}

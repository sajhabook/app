part of '../api_client.dart';

mixin _InvoicesApi on _SajhaBookApiBase {
  Future<List<Invoice>> fetchInvoices(String salonId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/businesses/$salonId/invoices',
      options: _authOptions,
    );
    final raw = response.data?['invoices'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => Invoice.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const <Invoice>[];
  }

  Future<void> recordPayment({
    required String salonId,
    required String invoiceId,
    required double amount,
    required String method,
  }) async {
    await _dio.post<void>(
      '/api/businesses/$salonId/invoices/$invoiceId/payments',
      data: <String, dynamic>{
        'amount': amount,
        'method': method,
      },
      options: _authOptions,
    );
  }
}

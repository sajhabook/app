import 'package:dio/dio.dart';

import '../models/models.dart';

part 'api/auth_api.dart';
part 'api/bookings_api.dart';
part 'api/invoices_api.dart';
part 'api/business_api.dart';

class SajhaBookApi extends _SajhaBookApiBase
    with _AuthApi, _SalonApi, _BookingsApi, _InvoicesApi {
  SajhaBookApi({required super.baseUrl});
}

abstract class _SajhaBookApiBase {
  _SajhaBookApiBase({required this.baseUrl})
      : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 15),
            headers: const <String, dynamic>{
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException err, ErrorInterceptorHandler handler) {
          _maybeNotifyUnauthorized(
            err.requestOptions,
            err.response?.statusCode,
          );
          return handler.next(err);
        },
      ),
    );
  }

  final String baseUrl;

  /// Set by [SessionNotifier] so 401/403 on authenticated routes clears the session.
  void Function()? onUnauthorized;

  final Dio _dio;
  String? _accessToken;
  bool _unauthorizedNotified = false;

  static bool _isPublicAuthPath(String path) {
    return path == '/api/auth/login' || path == '/api/auth/register';
  }

  void _maybeNotifyUnauthorized(RequestOptions ro, int? statusCode) {
    if (statusCode != 401 && statusCode != 403) return;
    if (_isPublicAuthPath(ro.path)) return;
    final auth = ro.headers['Authorization'];
    if (auth is! String || auth.isEmpty) return;
    if (_unauthorizedNotified) return;
    _unauthorizedNotified = true;
    onUnauthorized?.call();
  }

  set accessToken(String? value) {
    _accessToken = value;
    if (value != null && value.isNotEmpty) {
      _unauthorizedNotified = false;
    }
  }

  Options get _authOptions => Options(
        headers: <String, String>{
          if (_accessToken != null && _accessToken!.isNotEmpty)
            'Authorization': 'Bearer $_accessToken',
        },
      );
}

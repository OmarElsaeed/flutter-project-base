import 'package:dio/dio.dart';

import '../storage/secure_storage_service.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

/// Builds and owns the single configured [Dio] every RemoteDataSource uses.
///
/// WHY centralise: base URL, timeouts, and the interceptor chain live in ONE
/// place. Features ask DI for `ApiClient().dio` and can never construct their
/// own Dio (and so can never forget the auth/logging interceptors).
class ApiClient {
  ApiClient({
    required SecureStorageService secureStorage,
    String baseUrl = _defaultBaseUrl,
  }) {
    // Bare client (no AuthInterceptor) reserved for token refresh + replay.
    final refreshClient = Dio(BaseOptions(baseUrl: baseUrl));

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
      ),
    );
    _dio.interceptors.addAll([
      AuthInterceptor(secureStorage: secureStorage, refreshClient: refreshClient),
      LoggingInterceptor(),
    ]);
  }

  // Placeholder base URL — point this at the real backend per build flavor.
  static const String _defaultBaseUrl = 'https://api.example.com';

  late final Dio _dio;

  Dio get dio => _dio;
}

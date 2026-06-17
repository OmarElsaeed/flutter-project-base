import 'package:dio/dio.dart';

import '../../storage/secure_storage_service.dart';

/// Injects the bearer token on every request and performs silent token refresh
/// with request queuing on a 401.
///
/// WHY [QueuedInterceptor]: Dio processes a queued interceptor's errors one at a
/// time. So if several in-flight requests all 401 at once, exactly ONE refresh
/// runs — the rest wait in the queue and then read the freshly-stored token.
/// That is the "request queuing" requirement, without us hand-rolling a queue.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required SecureStorageService secureStorage,
    required Dio refreshClient,
    this.onSessionExpired,
  })  : _secureStorage = secureStorage,
        _refreshClient = refreshClient;

  final SecureStorageService _secureStorage;

  /// A SEPARATE Dio with no [AuthInterceptor] attached. Used only to call the
  /// refresh endpoint and to replay the failed request, which prevents an
  /// infinite 401 loop back through this same interceptor.
  final Dio _refreshClient;

  /// Invoked when refresh fails, so the app can drop the user back to login.
  final Future<void> Function()? onSessionExpired;

  static const String _refreshPath = '/auth/refresh';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isAuthError = err.response?.statusCode == 401;
    final isRefreshCall = err.requestOptions.path == _refreshPath;

    // Only intercept genuine 401s on normal calls. Anything else flows through.
    if (!isAuthError || isRefreshCall) {
      return handler.next(err);
    }

    final refreshToken = await _secureStorage.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _expireSession();
      return handler.next(err);
    }

    try {
      final newAccessToken = await _refreshTokens(refreshToken);
      final response = await _replay(err.requestOptions, newAccessToken);
      return handler.resolve(response);
    } on DioException catch (_) {
      await _expireSession();
      return handler.next(err);
    }
  }

  /// Exchanges the refresh token for a new access token and persists both.
  Future<String> _refreshTokens(String refreshToken) async {
    final response = await _refreshClient.post<Map<String, dynamic>>(
      _refreshPath,
      data: {'refresh_token': refreshToken},
    );
    final data = response.data ?? const <String, dynamic>{};
    final newAccess = data['access_token'] as String;
    final newRefresh = data['refresh_token'] as String?;
    await _secureStorage.writeAccessToken(newAccess);
    if (newRefresh != null) await _secureStorage.writeRefreshToken(newRefresh);
    return newAccess;
  }

  /// Re-issues the original request with the new token via [_refreshClient].
  Future<Response<dynamic>> _replay(
    RequestOptions options,
    String accessToken,
  ) {
    final headers = Map<String, dynamic>.from(options.headers)
      ..['Authorization'] = 'Bearer $accessToken';
    return _refreshClient.request<dynamic>(
      options.path,
      data: options.data,
      queryParameters: options.queryParameters,
      cancelToken: options.cancelToken,
      options: Options(
        method: options.method,
        headers: headers,
        responseType: options.responseType,
        contentType: options.contentType,
      ),
    );
  }

  Future<void> _expireSession() async {
    await _secureStorage.clear();
    final callback = onSessionExpired;
    if (callback != null) await callback();
  }
}

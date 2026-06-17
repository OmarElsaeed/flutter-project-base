import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../models/auth_token_model.dart';
import '../models/user_model.dart';

/// Talks to the auth HTTP API. Returns wire models (never domain entities) and
/// THROWS typed [AppException]s on failure. The repository is responsible for
/// catching those — exceptions stop here at the edge of the data layer.
abstract interface class AuthRemoteDataSource {
  Future<({UserModel user, AuthTokenModel token})> login({
    required String email,
    required String password,
  });

  Future<({UserModel user, AuthTokenModel token})> register({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<({UserModel user, AuthTokenModel token})> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return _parseSession(response.data);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  @override
  Future<({UserModel user, AuthTokenModel token})> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/register',
        data: {'name': name, 'email': email, 'password': password},
      );
      return _parseSession(response.data);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/auth/me');
      final data = response.data;
      if (data == null) throw const ServerException('Empty response');
      return UserModel.fromJson(data);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// Login/register both return `{ "user": {...}, "access_token": "...",
  /// "refresh_token": "..." }`, so the token model reads the top-level keys.
  ({UserModel user, AuthTokenModel token}) _parseSession(
    Map<String, dynamic>? data,
  ) {
    if (data == null) throw const ServerException('Empty response');
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    final token = AuthTokenModel.fromJson(data);
    return (user: user, token: token);
  }

  /// Translates Dio's transport errors into our typed exceptions. The repository
  /// then maps these to [AuthFailure]s — keeping HTTP knowledge out of domain.
  AppException _mapDioException(DioException e) {
    final statusCode = e.response?.statusCode;
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkException();
      default:
        if (statusCode == 401) return const InvalidCredentialsException();
        if (statusCode != null && statusCode >= 500) {
          return ServerException('Server error', statusCode);
        }
        return ServerException(e.message ?? 'Unexpected error', statusCode);
    }
  }
}

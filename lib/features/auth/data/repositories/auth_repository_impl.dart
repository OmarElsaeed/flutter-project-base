import 'package:fpdart/fpdart.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../domain/entities/auth_token.dart';
import '../../domain/failures/auth_failure.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/auth_token_model.dart';
import '../models/user_model.dart';
import '../sources/auth_remote_data_source.dart';

/// Bridges domain <-> data. THIS is where exceptions are caught and mapped to
/// typed [AuthFailure]s, and where tokens are persisted to secure storage.
/// Because every path returns `Either`, no exception ever reaches the Cubit.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureStorageService secureStorage,
  })  : _remoteDataSource = remoteDataSource,
        _secureStorage = secureStorage;

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorage;

  @override
  Future<Either<AuthFailure, AuthSession>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result =
          await _remoteDataSource.login(email: email, password: password);
      await _persistTokens(result.token);
      return Right((user: result.user.toDomain(), token: result.token.toDomain()));
    } on AppException catch (e) {
      return Left(_mapException(e));
    }
  }

  @override
  Future<Either<AuthFailure, AuthSession>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.register(
        name: name,
        email: email,
        password: password,
      );
      await _persistTokens(result.token);
      return Right((user: result.user.toDomain(), token: result.token.toDomain()));
    } on AppException catch (e) {
      return Left(_mapException(e));
    }
  }

  @override
  Future<Either<AuthFailure, AuthSession?>> restoreSession() async {
    try {
      final accessToken = await _secureStorage.readAccessToken();
      final refreshToken = await _secureStorage.readRefreshToken();
      // No stored tokens -> not an error, just "no session".
      if (accessToken == null || refreshToken == null) {
        return const Right(null);
      }
      final user = await _remoteDataSource.getCurrentUser();
      return Right((
        user: user.toDomain(),
        token: AuthToken(accessToken: accessToken, refreshToken: refreshToken),
      ));
    } on AppException catch (e) {
      return Left(_mapException(e));
    }
  }

  @override
  Future<Either<AuthFailure, Unit>> logout() async {
    await _secureStorage.clear();
    return const Right(unit);
  }

  Future<void> _persistTokens(AuthTokenModel token) async {
    await _secureStorage.writeAccessToken(token.accessToken);
    await _secureStorage.writeRefreshToken(token.refreshToken);
  }

  AuthFailure _mapException(AppException e) {
    return switch (e) {
      InvalidCredentialsException() => const AuthFailure.invalidCredentials(),
      UnauthorizedException() => const AuthFailure.invalidCredentials(),
      NetworkException() => const AuthFailure.network(),
      ServerException() => AuthFailure.server(e.message),
      _ => AuthFailure.unknown(e.message),
    };
  }
}

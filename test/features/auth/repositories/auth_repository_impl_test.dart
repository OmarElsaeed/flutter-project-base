import 'package:base/core/error/exceptions.dart';
import 'package:base/core/storage/secure_storage_service.dart';
import 'package:base/features/auth/data/models/auth_token_model.dart';
import 'package:base/features/auth/data/models/user_model.dart';
import 'package:base/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:base/features/auth/data/sources/auth_remote_data_source.dart';
import 'package:base/features/auth/domain/failures/auth_failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockSecureStorageService extends Mock implements SecureStorageService {}

void main() {
  late MockAuthRemoteDataSource remote;
  late MockSecureStorageService storage;
  late AuthRepositoryImpl repository;

  const userModel = UserModel(id: '1', email: 'ada@example.com', name: 'Ada');
  const tokenModel =
      AuthTokenModel(accessToken: 'access', refreshToken: 'refresh');

  setUp(() {
    remote = MockAuthRemoteDataSource();
    storage = MockSecureStorageService();
    repository = AuthRepositoryImpl(
      remoteDataSource: remote,
      secureStorage: storage,
    );
    when(() => storage.writeAccessToken(any())).thenAnswer((_) async {});
    when(() => storage.writeRefreshToken(any())).thenAnswer((_) async {});
  });

  group('login', () {
    test('persists tokens and returns Right(session) on success', () async {
      when(
        () => remote.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => (user: userModel, token: tokenModel));

      final result =
          await repository.login(email: 'ada@example.com', password: 'pw');

      result.match(
        (_) => fail('expected Right'),
        (session) {
          expect(session.user.email, 'ada@example.com');
          expect(session.token.accessToken, 'access');
        },
      );
      verify(() => storage.writeAccessToken('access')).called(1);
      verify(() => storage.writeRefreshToken('refresh')).called(1);
    });

    test('maps InvalidCredentialsException to invalidCredentials failure',
        () async {
      when(
        () => remote.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(const InvalidCredentialsException());

      final result =
          await repository.login(email: 'ada@example.com', password: 'wrong');

      result.match(
        (failure) =>
            expect(failure, const AuthFailure.invalidCredentials()),
        (_) => fail('expected Left'),
      );
    });

    test('maps NetworkException to network failure', () async {
      when(
        () => remote.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(const NetworkException());

      final result =
          await repository.login(email: 'ada@example.com', password: 'pw');

      result.match(
        (failure) => expect(failure, const AuthFailure.network()),
        (_) => fail('expected Left'),
      );
    });
  });
}

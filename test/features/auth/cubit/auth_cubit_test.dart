import 'package:base/features/auth/domain/entities/auth_token.dart';
import 'package:base/features/auth/domain/entities/user.dart';
import 'package:base/features/auth/domain/failures/auth_failure.dart';
import 'package:base/features/auth/domain/repositories/auth_repository.dart';
import 'package:base/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:base/features/auth/presentation/cubit/auth_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;

  const user = User(id: '1', email: 'ada@example.com', name: 'Ada');
  const token = AuthToken(accessToken: 'access', refreshToken: 'refresh');
  const AuthSession session = (user: user, token: token);

  setUp(() {
    repository = MockAuthRepository();
  });

  group('AuthCubit.login', () {
    blocTest<AuthCubit, AuthState>(
      'emits [loading, authenticated] when credentials are valid',
      build: () {
        when(
          () => repository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => const Right(session));
        return AuthCubit(repository);
      },
      act: (cubit) => cubit.login(email: user.email, password: 'password123'),
      expect: () => const [
        AuthState.loading(),
        AuthState.authenticated(user, token),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, error(InvalidCredentialsFailure)] for invalid credentials',
      build: () {
        when(
          () => repository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer(
          (_) async => const Left(AuthFailure.invalidCredentials()),
        );
        return AuthCubit(repository);
      },
      act: (cubit) => cubit.login(email: user.email, password: 'wrong'),
      expect: () => const [
        AuthState.loading(),
        AuthState.error(AuthFailure.invalidCredentials()),
      ],
    );
  });

  group('AuthCubit.restoreSession', () {
    blocTest<AuthCubit, AuthState>(
      'emits [loading, unauthenticated] when there is no stored session',
      build: () {
        when(() => repository.restoreSession())
            .thenAnswer((_) async => const Right(null));
        return AuthCubit(repository);
      },
      act: (cubit) => cubit.restoreSession(),
      expect: () => const [
        AuthState.loading(),
        AuthState.unauthenticated(),
      ],
    );
  });
}

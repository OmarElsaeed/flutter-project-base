import 'package:fpdart/fpdart.dart';

import '../entities/auth_token.dart';
import '../entities/user.dart';
import '../failures/auth_failure.dart';

/// A successful authentication result: the user plus their tokens. A record
/// keeps this readable without needing a separate entity file.
typedef AuthSession = ({User user, AuthToken token});

/// The use-case boundary for auth.
///
/// WHY this is the boundary (no separate UseCase layer — architecture
/// decision): the repository *is* the contract the presentation layer depends
/// on. It returns `Either<AuthFailure, T>`; the implementation lives in `data/`
/// and must catch every exception so none escapes this boundary.
abstract interface class AuthRepository {
  Future<Either<AuthFailure, AuthSession>> login({
    required String email,
    required String password,
  });

  Future<Either<AuthFailure, AuthSession>> register({
    required String name,
    required String email,
    required String password,
  });

  /// Restores a previously stored session. The right side is `null` when there
  /// is no stored session (i.e. the user is simply logged out, not an error).
  Future<Either<AuthFailure, AuthSession?>> restoreSession();

  Future<Either<AuthFailure, Unit>> logout();
}

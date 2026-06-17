import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_failure.freezed.dart';

/// The auth feature's domain failure type.
///
/// WHY a feature-specific failure (instead of the generic core `Failure`): the
/// login UI must tell "wrong password" apart from "offline" to show the right
/// message, so [AuthRepository] returns `Either<AuthFailure, T>`. Each variant
/// is its own named class (e.g. [InvalidCredentialsFailure]) so callers and
/// tests can match on the exact case.
@freezed
class AuthFailure with _$AuthFailure {
  const factory AuthFailure.invalidCredentials() = InvalidCredentialsFailure;
  const factory AuthFailure.userNotFound() = UserNotFoundFailure;
  const factory AuthFailure.emailAlreadyInUse() = EmailAlreadyInUseFailure;
  const factory AuthFailure.network() = NetworkAuthFailure;
  const factory AuthFailure.server([String? message]) = ServerAuthFailure;
  const factory AuthFailure.unknown([String? message]) = UnknownAuthFailure;
}

/// UI-facing copy for each failure, kept in one place.
extension AuthFailureMessage on AuthFailure {
  String get message => when(
        invalidCredentials: () => 'Incorrect email or password.',
        userNotFound: () => 'No account found for that email.',
        emailAlreadyInUse: () => 'That email is already registered.',
        network: () => 'No internet connection.',
        server: (msg) => msg ?? 'Something went wrong on our end.',
        unknown: (msg) => msg ?? 'Something went wrong. Please try again.',
      );
}

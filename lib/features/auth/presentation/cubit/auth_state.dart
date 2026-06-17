import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/auth_token.dart';
import '../../domain/entities/user.dart';
import '../../domain/failures/auth_failure.dart';

part 'auth_state.freezed.dart';

/// Sealed UI state for auth.
///
/// WHY a sealed union (not `isLoading`/`hasError` flags): every state is a
/// distinct, exhaustively-handled case. The UI switches on the case and can't
/// represent impossible combinations like "loading AND error".
@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.authenticated(User user, AuthToken token) =
      AuthAuthenticated;
  const factory AuthState.unauthenticated() = AuthUnauthenticated;
  const factory AuthState.error(AuthFailure failure) = AuthError;
}

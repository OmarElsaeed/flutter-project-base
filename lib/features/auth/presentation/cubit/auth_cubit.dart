import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Drives the auth flow and exposes sealed [AuthState] to the UI.
///
/// WHY a Cubit (not full BLoC): auth has simple, directly-invoked actions
/// (`login`, `logout`, `restoreSession`) with no event stream to transform, so
/// Cubit is the right default (architecture decision). Its only job is to map
/// repository results to states — no business rules live here.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState.initial());

  final AuthRepository _repository;

  Future<void> login({required String email, required String password}) async {
    emit(const AuthState.loading());
    final result = await _repository.login(email: email, password: password);
    result.match(
      (failure) => emit(AuthState.error(failure)),
      (session) => emit(AuthState.authenticated(session.user, session.token)),
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());
    final result = await _repository.register(
      name: name,
      email: email,
      password: password,
    );
    result.match(
      (failure) => emit(AuthState.error(failure)),
      (session) => emit(AuthState.authenticated(session.user, session.token)),
    );
  }

  /// Called once at startup. A failed restore is treated as "logged out" rather
  /// than surfacing an error screen on a cold boot.
  Future<void> restoreSession() async {
    emit(const AuthState.loading());
    final result = await _repository.restoreSession();
    result.match(
      (_) => emit(const AuthState.unauthenticated()),
      (session) => session == null
          ? emit(const AuthState.unauthenticated())
          : emit(AuthState.authenticated(session.user, session.token)),
    );
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(const AuthState.unauthenticated());
  }
}

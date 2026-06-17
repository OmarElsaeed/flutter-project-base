import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_token.freezed.dart';

/// Domain entity for the auth token pair. Pure Dart (see [User] for the why).
@freezed
class AuthToken with _$AuthToken {
  const factory AuthToken({
    required String accessToken,
    required String refreshToken,
  }) = _AuthToken;
}

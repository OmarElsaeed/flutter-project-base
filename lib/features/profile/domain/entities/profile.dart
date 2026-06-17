import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

/// STUB domain entity.
@freezed
class Profile with _$Profile {
  const factory Profile({
    required String id,
    required String displayName,
    String? bio,
    String? avatarUrl,
  }) = _Profile;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

/// Domain entity for a signed-in user.
///
/// WHY no `fromJson` here: entities are pure Dart and know nothing about the
/// wire format. JSON lives on [UserModel] in `data/`; the model maps to this
/// (hard rule 1 — `domain/` never imports json, Dio, or Flutter).
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String name,
    String? avatarUrl,
  }) = _User;
}

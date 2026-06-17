import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Wire model for a user. Lives in `data/` and owns the JSON shape; the domain
/// [User] stays json-free. `freezed` + `json_serializable` generate equality
/// and (de)serialisation — never hand-written (architecture decision).
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

/// Mapping to the domain entity happens at the data boundary, as an extension,
/// so the model itself stays a plain data holder (hard rule 1).
extension UserModelX on UserModel {
  User toDomain() => User(
        id: id,
        email: email,
        name: name,
        avatarUrl: avatarUrl,
      );
}

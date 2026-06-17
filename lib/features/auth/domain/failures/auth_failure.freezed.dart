// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthFailure {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthFailureCopyWith<$Res> {
  factory $AuthFailureCopyWith(
          AuthFailure value, $Res Function(AuthFailure) then) =
      _$AuthFailureCopyWithImpl<$Res, AuthFailure>;
}

/// @nodoc
class _$AuthFailureCopyWithImpl<$Res, $Val extends AuthFailure>
    implements $AuthFailureCopyWith<$Res> {
  _$AuthFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InvalidCredentialsFailureImplCopyWith<$Res> {
  factory _$$InvalidCredentialsFailureImplCopyWith(
          _$InvalidCredentialsFailureImpl value,
          $Res Function(_$InvalidCredentialsFailureImpl) then) =
      __$$InvalidCredentialsFailureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InvalidCredentialsFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$InvalidCredentialsFailureImpl>
    implements _$$InvalidCredentialsFailureImplCopyWith<$Res> {
  __$$InvalidCredentialsFailureImplCopyWithImpl(
      _$InvalidCredentialsFailureImpl _value,
      $Res Function(_$InvalidCredentialsFailureImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InvalidCredentialsFailureImpl implements InvalidCredentialsFailure {
  const _$InvalidCredentialsFailureImpl();

  @override
  String toString() {
    return 'AuthFailure.invalidCredentials()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvalidCredentialsFailureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return invalidCredentials();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return invalidCredentials?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (invalidCredentials != null) {
      return invalidCredentials();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return invalidCredentials(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return invalidCredentials?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (invalidCredentials != null) {
      return invalidCredentials(this);
    }
    return orElse();
  }
}

abstract class InvalidCredentialsFailure implements AuthFailure {
  const factory InvalidCredentialsFailure() = _$InvalidCredentialsFailureImpl;
}

/// @nodoc
abstract class _$$UserNotFoundFailureImplCopyWith<$Res> {
  factory _$$UserNotFoundFailureImplCopyWith(_$UserNotFoundFailureImpl value,
          $Res Function(_$UserNotFoundFailureImpl) then) =
      __$$UserNotFoundFailureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UserNotFoundFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UserNotFoundFailureImpl>
    implements _$$UserNotFoundFailureImplCopyWith<$Res> {
  __$$UserNotFoundFailureImplCopyWithImpl(_$UserNotFoundFailureImpl _value,
      $Res Function(_$UserNotFoundFailureImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$UserNotFoundFailureImpl implements UserNotFoundFailure {
  const _$UserNotFoundFailureImpl();

  @override
  String toString() {
    return 'AuthFailure.userNotFound()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserNotFoundFailureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return userNotFound();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return userNotFound?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (userNotFound != null) {
      return userNotFound();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return userNotFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return userNotFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (userNotFound != null) {
      return userNotFound(this);
    }
    return orElse();
  }
}

abstract class UserNotFoundFailure implements AuthFailure {
  const factory UserNotFoundFailure() = _$UserNotFoundFailureImpl;
}

/// @nodoc
abstract class _$$EmailAlreadyInUseFailureImplCopyWith<$Res> {
  factory _$$EmailAlreadyInUseFailureImplCopyWith(
          _$EmailAlreadyInUseFailureImpl value,
          $Res Function(_$EmailAlreadyInUseFailureImpl) then) =
      __$$EmailAlreadyInUseFailureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EmailAlreadyInUseFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$EmailAlreadyInUseFailureImpl>
    implements _$$EmailAlreadyInUseFailureImplCopyWith<$Res> {
  __$$EmailAlreadyInUseFailureImplCopyWithImpl(
      _$EmailAlreadyInUseFailureImpl _value,
      $Res Function(_$EmailAlreadyInUseFailureImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$EmailAlreadyInUseFailureImpl implements EmailAlreadyInUseFailure {
  const _$EmailAlreadyInUseFailureImpl();

  @override
  String toString() {
    return 'AuthFailure.emailAlreadyInUse()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailAlreadyInUseFailureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return emailAlreadyInUse();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return emailAlreadyInUse?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (emailAlreadyInUse != null) {
      return emailAlreadyInUse();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return emailAlreadyInUse(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return emailAlreadyInUse?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (emailAlreadyInUse != null) {
      return emailAlreadyInUse(this);
    }
    return orElse();
  }
}

abstract class EmailAlreadyInUseFailure implements AuthFailure {
  const factory EmailAlreadyInUseFailure() = _$EmailAlreadyInUseFailureImpl;
}

/// @nodoc
abstract class _$$NetworkAuthFailureImplCopyWith<$Res> {
  factory _$$NetworkAuthFailureImplCopyWith(_$NetworkAuthFailureImpl value,
          $Res Function(_$NetworkAuthFailureImpl) then) =
      __$$NetworkAuthFailureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NetworkAuthFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$NetworkAuthFailureImpl>
    implements _$$NetworkAuthFailureImplCopyWith<$Res> {
  __$$NetworkAuthFailureImplCopyWithImpl(_$NetworkAuthFailureImpl _value,
      $Res Function(_$NetworkAuthFailureImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$NetworkAuthFailureImpl implements NetworkAuthFailure {
  const _$NetworkAuthFailureImpl();

  @override
  String toString() {
    return 'AuthFailure.network()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NetworkAuthFailureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return network();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return network?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class NetworkAuthFailure implements AuthFailure {
  const factory NetworkAuthFailure() = _$NetworkAuthFailureImpl;
}

/// @nodoc
abstract class _$$ServerAuthFailureImplCopyWith<$Res> {
  factory _$$ServerAuthFailureImplCopyWith(_$ServerAuthFailureImpl value,
          $Res Function(_$ServerAuthFailureImpl) then) =
      __$$ServerAuthFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$ServerAuthFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$ServerAuthFailureImpl>
    implements _$$ServerAuthFailureImplCopyWith<$Res> {
  __$$ServerAuthFailureImplCopyWithImpl(_$ServerAuthFailureImpl _value,
      $Res Function(_$ServerAuthFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$ServerAuthFailureImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServerAuthFailureImpl implements ServerAuthFailure {
  const _$ServerAuthFailureImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AuthFailure.server(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerAuthFailureImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerAuthFailureImplCopyWith<_$ServerAuthFailureImpl> get copyWith =>
      __$$ServerAuthFailureImplCopyWithImpl<_$ServerAuthFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return server(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return server?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class ServerAuthFailure implements AuthFailure {
  const factory ServerAuthFailure([final String? message]) =
      _$ServerAuthFailureImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$ServerAuthFailureImplCopyWith<_$ServerAuthFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownAuthFailureImplCopyWith<$Res> {
  factory _$$UnknownAuthFailureImplCopyWith(_$UnknownAuthFailureImpl value,
          $Res Function(_$UnknownAuthFailureImpl) then) =
      __$$UnknownAuthFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$UnknownAuthFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UnknownAuthFailureImpl>
    implements _$$UnknownAuthFailureImplCopyWith<$Res> {
  __$$UnknownAuthFailureImplCopyWithImpl(_$UnknownAuthFailureImpl _value,
      $Res Function(_$UnknownAuthFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$UnknownAuthFailureImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnknownAuthFailureImpl implements UnknownAuthFailure {
  const _$UnknownAuthFailureImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AuthFailure.unknown(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownAuthFailureImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownAuthFailureImplCopyWith<_$UnknownAuthFailureImpl> get copyWith =>
      __$$UnknownAuthFailureImplCopyWithImpl<_$UnknownAuthFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function() userNotFound,
    required TResult Function() emailAlreadyInUse,
    required TResult Function() network,
    required TResult Function(String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return unknown(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function()? userNotFound,
    TResult? Function()? emailAlreadyInUse,
    TResult? Function()? network,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return unknown?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function()? userNotFound,
    TResult Function()? emailAlreadyInUse,
    TResult Function()? network,
    TResult Function(String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentialsFailure value)
        invalidCredentials,
    required TResult Function(UserNotFoundFailure value) userNotFound,
    required TResult Function(EmailAlreadyInUseFailure value) emailAlreadyInUse,
    required TResult Function(NetworkAuthFailure value) network,
    required TResult Function(ServerAuthFailure value) server,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult? Function(UserNotFoundFailure value)? userNotFound,
    TResult? Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult? Function(NetworkAuthFailure value)? network,
    TResult? Function(ServerAuthFailure value)? server,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentialsFailure value)? invalidCredentials,
    TResult Function(UserNotFoundFailure value)? userNotFound,
    TResult Function(EmailAlreadyInUseFailure value)? emailAlreadyInUse,
    TResult Function(NetworkAuthFailure value)? network,
    TResult Function(ServerAuthFailure value)? server,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownAuthFailure implements AuthFailure {
  const factory UnknownAuthFailure([final String? message]) =
      _$UnknownAuthFailureImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$UnknownAuthFailureImplCopyWith<_$UnknownAuthFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_logged_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

AuthLoggedIn _$AuthLoggedInFromJson(Map<String, dynamic> json) {
  return _AuthLoggedIn.fromJson(json);
}

/// @nodoc
mixin _$AuthLoggedIn {
  String get userId => throw _privateConstructorUsedError;
  UserType get type => throw _privateConstructorUsedError;
  String get accessToken => throw _privateConstructorUsedError;
  String get refreshToken => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $AuthLoggedInCopyWith<AuthLoggedIn> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthLoggedInCopyWith<$Res> {
  factory $AuthLoggedInCopyWith(
          AuthLoggedIn value, $Res Function(AuthLoggedIn) then) =
      _$AuthLoggedInCopyWithImpl<$Res, AuthLoggedIn>;
  @useResult
  $Res call(
      {String userId,
      UserType type,
      String accessToken,
      String refreshToken,
      String? email});
}

/// @nodoc
class _$AuthLoggedInCopyWithImpl<$Res, $Val extends AuthLoggedIn>
    implements $AuthLoggedInCopyWith<$Res> {
  _$AuthLoggedInCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? type = null,
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? email = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as UserType,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthLoggedInImplCopyWith<$Res>
    implements $AuthLoggedInCopyWith<$Res> {
  factory _$$AuthLoggedInImplCopyWith(
          _$AuthLoggedInImpl value, $Res Function(_$AuthLoggedInImpl) then) =
      __$$AuthLoggedInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      UserType type,
      String accessToken,
      String refreshToken,
      String? email});
}

/// @nodoc
class __$$AuthLoggedInImplCopyWithImpl<$Res>
    extends _$AuthLoggedInCopyWithImpl<$Res, _$AuthLoggedInImpl>
    implements _$$AuthLoggedInImplCopyWith<$Res> {
  __$$AuthLoggedInImplCopyWithImpl(
      _$AuthLoggedInImpl _value, $Res Function(_$AuthLoggedInImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? type = null,
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? email = freezed,
  }) {
    return _then(_$AuthLoggedInImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as UserType,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$AuthLoggedInImpl implements _AuthLoggedIn {
  const _$AuthLoggedInImpl(
      {required this.userId,
      required this.type,
      required this.accessToken,
      required this.refreshToken,
      this.email});

  factory _$AuthLoggedInImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthLoggedInImplFromJson(json);

  @override
  final String userId;
  @override
  final UserType type;
  @override
  final String accessToken;
  @override
  final String refreshToken;
  @override
  final String? email;

  @override
  String toString() {
    return 'AuthLoggedIn(userId: $userId, type: $type, accessToken: $accessToken, refreshToken: $refreshToken, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthLoggedInImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, type, accessToken, refreshToken, email);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthLoggedInImplCopyWith<_$AuthLoggedInImpl> get copyWith =>
      __$$AuthLoggedInImplCopyWithImpl<_$AuthLoggedInImpl>(this, _$identity);
}

abstract class _AuthLoggedIn implements AuthLoggedIn {
  const factory _AuthLoggedIn(
      {required final String userId,
      required final UserType type,
      required final String accessToken,
      required final String refreshToken,
      final String? email}) = _$AuthLoggedInImpl;

  factory _AuthLoggedIn.fromJson(Map<String, dynamic> json) =
      _$AuthLoggedInImpl.fromJson;

  @override
  String get userId;
  @override
  UserType get type;
  @override
  String get accessToken;
  @override
  String get refreshToken;
  @override
  String? get email;
  @override
  @JsonKey(ignore: true)
  _$$AuthLoggedInImplCopyWith<_$AuthLoggedInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

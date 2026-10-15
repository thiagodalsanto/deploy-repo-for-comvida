// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_caregiver_sign_up.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$AuthCaregiverSignUp {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  bool get acceptedMarketing => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthCaregiverSignUpCopyWith<AuthCaregiverSignUp> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthCaregiverSignUpCopyWith<$Res> {
  factory $AuthCaregiverSignUpCopyWith(
          AuthCaregiverSignUp value, $Res Function(AuthCaregiverSignUp) then) =
      _$AuthCaregiverSignUpCopyWithImpl<$Res, AuthCaregiverSignUp>;
  @useResult
  $Res call(
      {String email, String password, bool acceptedMarketing, String name});
}

/// @nodoc
class _$AuthCaregiverSignUpCopyWithImpl<$Res, $Val extends AuthCaregiverSignUp>
    implements $AuthCaregiverSignUpCopyWith<$Res> {
  _$AuthCaregiverSignUpCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? acceptedMarketing = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      acceptedMarketing: null == acceptedMarketing
          ? _value.acceptedMarketing
          : acceptedMarketing // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthCaregiverSignUpImplCopyWith<$Res>
    implements $AuthCaregiverSignUpCopyWith<$Res> {
  factory _$$AuthCaregiverSignUpImplCopyWith(_$AuthCaregiverSignUpImpl value,
          $Res Function(_$AuthCaregiverSignUpImpl) then) =
      __$$AuthCaregiverSignUpImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email, String password, bool acceptedMarketing, String name});
}

/// @nodoc
class __$$AuthCaregiverSignUpImplCopyWithImpl<$Res>
    extends _$AuthCaregiverSignUpCopyWithImpl<$Res, _$AuthCaregiverSignUpImpl>
    implements _$$AuthCaregiverSignUpImplCopyWith<$Res> {
  __$$AuthCaregiverSignUpImplCopyWithImpl(_$AuthCaregiverSignUpImpl _value,
      $Res Function(_$AuthCaregiverSignUpImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? acceptedMarketing = null,
    Object? name = null,
  }) {
    return _then(_$AuthCaregiverSignUpImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      acceptedMarketing: null == acceptedMarketing
          ? _value.acceptedMarketing
          : acceptedMarketing // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$AuthCaregiverSignUpImpl implements _AuthCaregiverSignUp {
  const _$AuthCaregiverSignUpImpl(
      {required this.email,
      required this.password,
      required this.acceptedMarketing,
      required this.name});

  @override
  final String email;
  @override
  final String password;
  @override
  final bool acceptedMarketing;
  @override
  final String name;

  @override
  String toString() {
    return 'AuthCaregiverSignUp(email: $email, password: $password, acceptedMarketing: $acceptedMarketing, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthCaregiverSignUpImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.acceptedMarketing, acceptedMarketing) ||
                other.acceptedMarketing == acceptedMarketing) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, email, password, acceptedMarketing, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthCaregiverSignUpImplCopyWith<_$AuthCaregiverSignUpImpl> get copyWith =>
      __$$AuthCaregiverSignUpImplCopyWithImpl<_$AuthCaregiverSignUpImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthCaregiverSignUpImplToJson(
      this,
    );
  }
}

abstract class _AuthCaregiverSignUp implements AuthCaregiverSignUp {
  const factory _AuthCaregiverSignUp(
      {required final String email,
      required final String password,
      required final bool acceptedMarketing,
      required final String name}) = _$AuthCaregiverSignUpImpl;

  @override
  String get email;
  @override
  String get password;
  @override
  bool get acceptedMarketing;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$AuthCaregiverSignUpImplCopyWith<_$AuthCaregiverSignUpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

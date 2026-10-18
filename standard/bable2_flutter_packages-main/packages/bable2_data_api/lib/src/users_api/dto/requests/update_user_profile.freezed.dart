// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateUserProfile {
  String get email => throw _privateConstructorUsedError;
  bool get acceptedMarketing => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  UserProfileSurvivor? get survivor => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateUserProfileCopyWith<UpdateUserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateUserProfileCopyWith<$Res> {
  factory $UpdateUserProfileCopyWith(
          UpdateUserProfile value, $Res Function(UpdateUserProfile) then) =
      _$UpdateUserProfileCopyWithImpl<$Res, UpdateUserProfile>;
  @useResult
  $Res call(
      {String email,
      bool acceptedMarketing,
      String name,
      UserProfileSurvivor? survivor});

  $UserProfileSurvivorCopyWith<$Res>? get survivor;
}

/// @nodoc
class _$UpdateUserProfileCopyWithImpl<$Res, $Val extends UpdateUserProfile>
    implements $UpdateUserProfileCopyWith<$Res> {
  _$UpdateUserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? acceptedMarketing = null,
    Object? name = null,
    Object? survivor = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      acceptedMarketing: null == acceptedMarketing
          ? _value.acceptedMarketing
          : acceptedMarketing // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      survivor: freezed == survivor
          ? _value.survivor
          : survivor // ignore: cast_nullable_to_non_nullable
              as UserProfileSurvivor?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserProfileSurvivorCopyWith<$Res>? get survivor {
    if (_value.survivor == null) {
      return null;
    }

    return $UserProfileSurvivorCopyWith<$Res>(_value.survivor!, (value) {
      return _then(_value.copyWith(survivor: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateUserProfileImplCopyWith<$Res>
    implements $UpdateUserProfileCopyWith<$Res> {
  factory _$$UpdateUserProfileImplCopyWith(_$UpdateUserProfileImpl value,
          $Res Function(_$UpdateUserProfileImpl) then) =
      __$$UpdateUserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      bool acceptedMarketing,
      String name,
      UserProfileSurvivor? survivor});

  @override
  $UserProfileSurvivorCopyWith<$Res>? get survivor;
}

/// @nodoc
class __$$UpdateUserProfileImplCopyWithImpl<$Res>
    extends _$UpdateUserProfileCopyWithImpl<$Res, _$UpdateUserProfileImpl>
    implements _$$UpdateUserProfileImplCopyWith<$Res> {
  __$$UpdateUserProfileImplCopyWithImpl(_$UpdateUserProfileImpl _value,
      $Res Function(_$UpdateUserProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? acceptedMarketing = null,
    Object? name = null,
    Object? survivor = freezed,
  }) {
    return _then(_$UpdateUserProfileImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      acceptedMarketing: null == acceptedMarketing
          ? _value.acceptedMarketing
          : acceptedMarketing // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      survivor: freezed == survivor
          ? _value.survivor
          : survivor // ignore: cast_nullable_to_non_nullable
              as UserProfileSurvivor?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$UpdateUserProfileImpl implements _UpdateUserProfile {
  const _$UpdateUserProfileImpl(
      {required this.email,
      required this.acceptedMarketing,
      required this.name,
      this.survivor});

  @override
  final String email;
  @override
  final bool acceptedMarketing;
  @override
  final String name;
  @override
  final UserProfileSurvivor? survivor;

  @override
  String toString() {
    return 'UpdateUserProfile(email: $email, acceptedMarketing: $acceptedMarketing, name: $name, survivor: $survivor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserProfileImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.acceptedMarketing, acceptedMarketing) ||
                other.acceptedMarketing == acceptedMarketing) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.survivor, survivor) ||
                other.survivor == survivor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, email, acceptedMarketing, name, survivor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserProfileImplCopyWith<_$UpdateUserProfileImpl> get copyWith =>
      __$$UpdateUserProfileImplCopyWithImpl<_$UpdateUserProfileImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateUserProfileImplToJson(
      this,
    );
  }
}

abstract class _UpdateUserProfile implements UpdateUserProfile {
  const factory _UpdateUserProfile(
      {required final String email,
      required final bool acceptedMarketing,
      required final String name,
      final UserProfileSurvivor? survivor}) = _$UpdateUserProfileImpl;

  @override
  String get email;
  @override
  bool get acceptedMarketing;
  @override
  String get name;
  @override
  UserProfileSurvivor? get survivor;
  @override
  @JsonKey(ignore: true)
  _$$UpdateUserProfileImplCopyWith<_$UpdateUserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

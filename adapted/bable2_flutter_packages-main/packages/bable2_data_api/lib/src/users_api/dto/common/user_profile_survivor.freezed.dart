// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_survivor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

UserProfileSurvivor _$UserProfileSurvivorFromJson(Map<String, dynamic> json) {
  return _GlossaryExternalResource.fromJson(json);
}

/// @nodoc
mixin _$UserProfileSurvivor {
  UserAgeGroup? get ageGroup => throw _privateConstructorUsedError;
  UserGender? get gender => throw _privateConstructorUsedError;
  SurvivorLastStroke? get lastStroke => throw _privateConstructorUsedError;
  bool? get moreThanOneStroke => throw _privateConstructorUsedError;
  SurvivorAutonomyLevel? get autonomyLevel =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserProfileSurvivorCopyWith<UserProfileSurvivor> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileSurvivorCopyWith<$Res> {
  factory $UserProfileSurvivorCopyWith(
          UserProfileSurvivor value, $Res Function(UserProfileSurvivor) then) =
      _$UserProfileSurvivorCopyWithImpl<$Res, UserProfileSurvivor>;
  @useResult
  $Res call(
      {UserAgeGroup? ageGroup,
      UserGender? gender,
      SurvivorLastStroke? lastStroke,
      bool? moreThanOneStroke,
      SurvivorAutonomyLevel? autonomyLevel});
}

/// @nodoc
class _$UserProfileSurvivorCopyWithImpl<$Res, $Val extends UserProfileSurvivor>
    implements $UserProfileSurvivorCopyWith<$Res> {
  _$UserProfileSurvivorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ageGroup = freezed,
    Object? gender = freezed,
    Object? lastStroke = freezed,
    Object? moreThanOneStroke = freezed,
    Object? autonomyLevel = freezed,
  }) {
    return _then(_value.copyWith(
      ageGroup: freezed == ageGroup
          ? _value.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as UserAgeGroup?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as UserGender?,
      lastStroke: freezed == lastStroke
          ? _value.lastStroke
          : lastStroke // ignore: cast_nullable_to_non_nullable
              as SurvivorLastStroke?,
      moreThanOneStroke: freezed == moreThanOneStroke
          ? _value.moreThanOneStroke
          : moreThanOneStroke // ignore: cast_nullable_to_non_nullable
              as bool?,
      autonomyLevel: freezed == autonomyLevel
          ? _value.autonomyLevel
          : autonomyLevel // ignore: cast_nullable_to_non_nullable
              as SurvivorAutonomyLevel?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GlossaryExternalResourceImplCopyWith<$Res>
    implements $UserProfileSurvivorCopyWith<$Res> {
  factory _$$GlossaryExternalResourceImplCopyWith(
          _$GlossaryExternalResourceImpl value,
          $Res Function(_$GlossaryExternalResourceImpl) then) =
      __$$GlossaryExternalResourceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserAgeGroup? ageGroup,
      UserGender? gender,
      SurvivorLastStroke? lastStroke,
      bool? moreThanOneStroke,
      SurvivorAutonomyLevel? autonomyLevel});
}

/// @nodoc
class __$$GlossaryExternalResourceImplCopyWithImpl<$Res>
    extends _$UserProfileSurvivorCopyWithImpl<$Res,
        _$GlossaryExternalResourceImpl>
    implements _$$GlossaryExternalResourceImplCopyWith<$Res> {
  __$$GlossaryExternalResourceImplCopyWithImpl(
      _$GlossaryExternalResourceImpl _value,
      $Res Function(_$GlossaryExternalResourceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ageGroup = freezed,
    Object? gender = freezed,
    Object? lastStroke = freezed,
    Object? moreThanOneStroke = freezed,
    Object? autonomyLevel = freezed,
  }) {
    return _then(_$GlossaryExternalResourceImpl(
      ageGroup: freezed == ageGroup
          ? _value.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as UserAgeGroup?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as UserGender?,
      lastStroke: freezed == lastStroke
          ? _value.lastStroke
          : lastStroke // ignore: cast_nullable_to_non_nullable
              as SurvivorLastStroke?,
      moreThanOneStroke: freezed == moreThanOneStroke
          ? _value.moreThanOneStroke
          : moreThanOneStroke // ignore: cast_nullable_to_non_nullable
              as bool?,
      autonomyLevel: freezed == autonomyLevel
          ? _value.autonomyLevel
          : autonomyLevel // ignore: cast_nullable_to_non_nullable
              as SurvivorAutonomyLevel?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class _$GlossaryExternalResourceImpl implements _GlossaryExternalResource {
  const _$GlossaryExternalResourceImpl(
      {this.ageGroup,
      this.gender,
      this.lastStroke,
      this.moreThanOneStroke,
      this.autonomyLevel});

  factory _$GlossaryExternalResourceImpl.fromJson(Map<String, dynamic> json) =>
      _$$GlossaryExternalResourceImplFromJson(json);

  @override
  final UserAgeGroup? ageGroup;
  @override
  final UserGender? gender;
  @override
  final SurvivorLastStroke? lastStroke;
  @override
  final bool? moreThanOneStroke;
  @override
  final SurvivorAutonomyLevel? autonomyLevel;

  @override
  String toString() {
    return 'UserProfileSurvivor(ageGroup: $ageGroup, gender: $gender, lastStroke: $lastStroke, moreThanOneStroke: $moreThanOneStroke, autonomyLevel: $autonomyLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GlossaryExternalResourceImpl &&
            (identical(other.ageGroup, ageGroup) ||
                other.ageGroup == ageGroup) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.lastStroke, lastStroke) ||
                other.lastStroke == lastStroke) &&
            (identical(other.moreThanOneStroke, moreThanOneStroke) ||
                other.moreThanOneStroke == moreThanOneStroke) &&
            (identical(other.autonomyLevel, autonomyLevel) ||
                other.autonomyLevel == autonomyLevel));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, ageGroup, gender, lastStroke,
      moreThanOneStroke, autonomyLevel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GlossaryExternalResourceImplCopyWith<_$GlossaryExternalResourceImpl>
      get copyWith => __$$GlossaryExternalResourceImplCopyWithImpl<
          _$GlossaryExternalResourceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GlossaryExternalResourceImplToJson(
      this,
    );
  }
}

abstract class _GlossaryExternalResource implements UserProfileSurvivor {
  const factory _GlossaryExternalResource(
          {final UserAgeGroup? ageGroup,
          final UserGender? gender,
          final SurvivorLastStroke? lastStroke,
          final bool? moreThanOneStroke,
          final SurvivorAutonomyLevel? autonomyLevel}) =
      _$GlossaryExternalResourceImpl;

  factory _GlossaryExternalResource.fromJson(Map<String, dynamic> json) =
      _$GlossaryExternalResourceImpl.fromJson;

  @override
  UserAgeGroup? get ageGroup;
  @override
  UserGender? get gender;
  @override
  SurvivorLastStroke? get lastStroke;
  @override
  bool? get moreThanOneStroke;
  @override
  SurvivorAutonomyLevel? get autonomyLevel;
  @override
  @JsonKey(ignore: true)
  _$$GlossaryExternalResourceImplCopyWith<_$GlossaryExternalResourceImpl>
      get copyWith => throw _privateConstructorUsedError;
}

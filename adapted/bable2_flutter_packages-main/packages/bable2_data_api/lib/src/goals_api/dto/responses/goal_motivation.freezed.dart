// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_motivation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GoalMotivation _$GoalMotivationFromJson(Map<String, dynamic> json) {
  return _GoalMotivation.fromJson(json);
}

/// @nodoc
mixin _$GoalMotivation {
  String get id => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GoalMotivationCopyWith<GoalMotivation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoalMotivationCopyWith<$Res> {
  factory $GoalMotivationCopyWith(
          GoalMotivation value, $Res Function(GoalMotivation) then) =
      _$GoalMotivationCopyWithImpl<$Res, GoalMotivation>;
  @useResult
  $Res call(
      {String id, String description, DateTime createdAt, DateTime? updatedAt});
}

/// @nodoc
class _$GoalMotivationCopyWithImpl<$Res, $Val extends GoalMotivation>
    implements $GoalMotivationCopyWith<$Res> {
  _$GoalMotivationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GoalMotivationImplCopyWith<$Res>
    implements $GoalMotivationCopyWith<$Res> {
  factory _$$GoalMotivationImplCopyWith(_$GoalMotivationImpl value,
          $Res Function(_$GoalMotivationImpl) then) =
      __$$GoalMotivationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String description, DateTime createdAt, DateTime? updatedAt});
}

/// @nodoc
class __$$GoalMotivationImplCopyWithImpl<$Res>
    extends _$GoalMotivationCopyWithImpl<$Res, _$GoalMotivationImpl>
    implements _$$GoalMotivationImplCopyWith<$Res> {
  __$$GoalMotivationImplCopyWithImpl(
      _$GoalMotivationImpl _value, $Res Function(_$GoalMotivationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$GoalMotivationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GoalMotivationImpl implements _GoalMotivation {
  const _$GoalMotivationImpl(
      {required this.id,
      required this.description,
      required this.createdAt,
      this.updatedAt});

  factory _$GoalMotivationImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoalMotivationImplFromJson(json);

  @override
  final String id;
  @override
  final String description;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'GoalMotivation(id: $id, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoalMotivationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, description, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GoalMotivationImplCopyWith<_$GoalMotivationImpl> get copyWith =>
      __$$GoalMotivationImplCopyWithImpl<_$GoalMotivationImpl>(
          this, _$identity);
}

abstract class _GoalMotivation implements GoalMotivation {
  const factory _GoalMotivation(
      {required final String id,
      required final String description,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$GoalMotivationImpl;

  factory _GoalMotivation.fromJson(Map<String, dynamic> json) =
      _$GoalMotivationImpl.fromJson;

  @override
  String get id;
  @override
  String get description;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$GoalMotivationImplCopyWith<_$GoalMotivationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

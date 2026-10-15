// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_goal_motivation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateGoalMotivation {
  String get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateGoalMotivationCopyWith<UpdateGoalMotivation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateGoalMotivationCopyWith<$Res> {
  factory $UpdateGoalMotivationCopyWith(UpdateGoalMotivation value,
          $Res Function(UpdateGoalMotivation) then) =
      _$UpdateGoalMotivationCopyWithImpl<$Res, UpdateGoalMotivation>;
  @useResult
  $Res call({String description});
}

/// @nodoc
class _$UpdateGoalMotivationCopyWithImpl<$Res,
        $Val extends UpdateGoalMotivation>
    implements $UpdateGoalMotivationCopyWith<$Res> {
  _$UpdateGoalMotivationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateGoalMotivationImplCopyWith<$Res>
    implements $UpdateGoalMotivationCopyWith<$Res> {
  factory _$$UpdateGoalMotivationImplCopyWith(_$UpdateGoalMotivationImpl value,
          $Res Function(_$UpdateGoalMotivationImpl) then) =
      __$$UpdateGoalMotivationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String description});
}

/// @nodoc
class __$$UpdateGoalMotivationImplCopyWithImpl<$Res>
    extends _$UpdateGoalMotivationCopyWithImpl<$Res, _$UpdateGoalMotivationImpl>
    implements _$$UpdateGoalMotivationImplCopyWith<$Res> {
  __$$UpdateGoalMotivationImplCopyWithImpl(_$UpdateGoalMotivationImpl _value,
      $Res Function(_$UpdateGoalMotivationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
  }) {
    return _then(_$UpdateGoalMotivationImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$UpdateGoalMotivationImpl implements _UpdateGoalMotivation {
  const _$UpdateGoalMotivationImpl({required this.description});

  @override
  final String description;

  @override
  String toString() {
    return 'UpdateGoalMotivation(description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateGoalMotivationImpl &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateGoalMotivationImplCopyWith<_$UpdateGoalMotivationImpl>
      get copyWith =>
          __$$UpdateGoalMotivationImplCopyWithImpl<_$UpdateGoalMotivationImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateGoalMotivationImplToJson(
      this,
    );
  }
}

abstract class _UpdateGoalMotivation implements UpdateGoalMotivation {
  const factory _UpdateGoalMotivation({required final String description}) =
      _$UpdateGoalMotivationImpl;

  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$UpdateGoalMotivationImplCopyWith<_$UpdateGoalMotivationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

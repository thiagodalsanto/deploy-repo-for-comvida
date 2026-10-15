// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_goal_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateGoalStep {
  String get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateGoalStepCopyWith<UpdateGoalStep> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateGoalStepCopyWith<$Res> {
  factory $UpdateGoalStepCopyWith(
          UpdateGoalStep value, $Res Function(UpdateGoalStep) then) =
      _$UpdateGoalStepCopyWithImpl<$Res, UpdateGoalStep>;
  @useResult
  $Res call({String description});
}

/// @nodoc
class _$UpdateGoalStepCopyWithImpl<$Res, $Val extends UpdateGoalStep>
    implements $UpdateGoalStepCopyWith<$Res> {
  _$UpdateGoalStepCopyWithImpl(this._value, this._then);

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
abstract class _$$UpdateGoalStepImplCopyWith<$Res>
    implements $UpdateGoalStepCopyWith<$Res> {
  factory _$$UpdateGoalStepImplCopyWith(_$UpdateGoalStepImpl value,
          $Res Function(_$UpdateGoalStepImpl) then) =
      __$$UpdateGoalStepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String description});
}

/// @nodoc
class __$$UpdateGoalStepImplCopyWithImpl<$Res>
    extends _$UpdateGoalStepCopyWithImpl<$Res, _$UpdateGoalStepImpl>
    implements _$$UpdateGoalStepImplCopyWith<$Res> {
  __$$UpdateGoalStepImplCopyWithImpl(
      _$UpdateGoalStepImpl _value, $Res Function(_$UpdateGoalStepImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
  }) {
    return _then(_$UpdateGoalStepImpl(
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
class _$UpdateGoalStepImpl implements _UpdateGoalStep {
  const _$UpdateGoalStepImpl({required this.description});

  @override
  final String description;

  @override
  String toString() {
    return 'UpdateGoalStep(description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateGoalStepImpl &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateGoalStepImplCopyWith<_$UpdateGoalStepImpl> get copyWith =>
      __$$UpdateGoalStepImplCopyWithImpl<_$UpdateGoalStepImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateGoalStepImplToJson(
      this,
    );
  }
}

abstract class _UpdateGoalStep implements UpdateGoalStep {
  const factory _UpdateGoalStep({required final String description}) =
      _$UpdateGoalStepImpl;

  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$UpdateGoalStepImplCopyWith<_$UpdateGoalStepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

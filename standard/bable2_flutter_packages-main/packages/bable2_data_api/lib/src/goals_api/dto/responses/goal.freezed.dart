// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Goal _$GoalFromJson(Map<String, dynamic> json) {
  return _Goal.fromJson(json);
}

/// @nodoc
mixin _$Goal {
  String get id => throw _privateConstructorUsedError;
  String get goal => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get finishedAt => throw _privateConstructorUsedError;
  int? get currentStep => throw _privateConstructorUsedError;
  String? get currentStepDescription => throw _privateConstructorUsedError;
  int? get achievedSteps => throw _privateConstructorUsedError;
  int? get totalSteps => throw _privateConstructorUsedError;
  bool? get hasNextStep => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GoalCopyWith<Goal> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoalCopyWith<$Res> {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) then) =
      _$GoalCopyWithImpl<$Res, Goal>;
  @useResult
  $Res call(
      {String id,
      String goal,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? finishedAt,
      int? currentStep,
      String? currentStepDescription,
      int? achievedSteps,
      int? totalSteps,
      bool? hasNextStep,
      DateTime? updatedAt});
}

/// @nodoc
class _$GoalCopyWithImpl<$Res, $Val extends Goal>
    implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? goal = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? currentStep = freezed,
    Object? currentStepDescription = freezed,
    Object? achievedSteps = freezed,
    Object? totalSteps = freezed,
    Object? hasNextStep = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStepDescription: freezed == currentStepDescription
          ? _value.currentStepDescription
          : currentStepDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      achievedSteps: freezed == achievedSteps
          ? _value.achievedSteps
          : achievedSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSteps: freezed == totalSteps
          ? _value.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNextStep: freezed == hasNextStep
          ? _value.hasNextStep
          : hasNextStep // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GoalImplCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$$GoalImplCopyWith(
          _$GoalImpl value, $Res Function(_$GoalImpl) then) =
      __$$GoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String goal,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? finishedAt,
      int? currentStep,
      String? currentStepDescription,
      int? achievedSteps,
      int? totalSteps,
      bool? hasNextStep,
      DateTime? updatedAt});
}

/// @nodoc
class __$$GoalImplCopyWithImpl<$Res>
    extends _$GoalCopyWithImpl<$Res, _$GoalImpl>
    implements _$$GoalImplCopyWith<$Res> {
  __$$GoalImplCopyWithImpl(_$GoalImpl _value, $Res Function(_$GoalImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? goal = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? currentStep = freezed,
    Object? currentStepDescription = freezed,
    Object? achievedSteps = freezed,
    Object? totalSteps = freezed,
    Object? hasNextStep = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$GoalImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStepDescription: freezed == currentStepDescription
          ? _value.currentStepDescription
          : currentStepDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      achievedSteps: freezed == achievedSteps
          ? _value.achievedSteps
          : achievedSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSteps: freezed == totalSteps
          ? _value.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNextStep: freezed == hasNextStep
          ? _value.hasNextStep
          : hasNextStep // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GoalImpl implements _Goal {
  const _$GoalImpl(
      {required this.id,
      required this.goal,
      required this.createdAt,
      this.startedAt,
      this.finishedAt,
      this.currentStep,
      this.currentStepDescription,
      this.achievedSteps,
      this.totalSteps,
      this.hasNextStep,
      this.updatedAt});

  factory _$GoalImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoalImplFromJson(json);

  @override
  final String id;
  @override
  final String goal;
  @override
  final DateTime createdAt;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? finishedAt;
  @override
  final int? currentStep;
  @override
  final String? currentStepDescription;
  @override
  final int? achievedSteps;
  @override
  final int? totalSteps;
  @override
  final bool? hasNextStep;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Goal(id: $id, goal: $goal, createdAt: $createdAt, startedAt: $startedAt, finishedAt: $finishedAt, currentStep: $currentStep, currentStepDescription: $currentStepDescription, achievedSteps: $achievedSteps, totalSteps: $totalSteps, hasNextStep: $hasNextStep, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoalImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            (identical(other.currentStepDescription, currentStepDescription) ||
                other.currentStepDescription == currentStepDescription) &&
            (identical(other.achievedSteps, achievedSteps) ||
                other.achievedSteps == achievedSteps) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.hasNextStep, hasNextStep) ||
                other.hasNextStep == hasNextStep) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      goal,
      createdAt,
      startedAt,
      finishedAt,
      currentStep,
      currentStepDescription,
      achievedSteps,
      totalSteps,
      hasNextStep,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GoalImplCopyWith<_$GoalImpl> get copyWith =>
      __$$GoalImplCopyWithImpl<_$GoalImpl>(this, _$identity);
}

abstract class _Goal implements Goal {
  const factory _Goal(
      {required final String id,
      required final String goal,
      required final DateTime createdAt,
      final DateTime? startedAt,
      final DateTime? finishedAt,
      final int? currentStep,
      final String? currentStepDescription,
      final int? achievedSteps,
      final int? totalSteps,
      final bool? hasNextStep,
      final DateTime? updatedAt}) = _$GoalImpl;

  factory _Goal.fromJson(Map<String, dynamic> json) = _$GoalImpl.fromJson;

  @override
  String get id;
  @override
  String get goal;
  @override
  DateTime get createdAt;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get finishedAt;
  @override
  int? get currentStep;
  @override
  String? get currentStepDescription;
  @override
  int? get achievedSteps;
  @override
  int? get totalSteps;
  @override
  bool? get hasNextStep;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$GoalImplCopyWith<_$GoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_step_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GoalStepSummary _$GoalStepSummaryFromJson(Map<String, dynamic> json) {
  return _GoalStepSummary.fromJson(json);
}

/// @nodoc
mixin _$GoalStepSummary {
  String get id => throw _privateConstructorUsedError;
  int get step => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  bool get started => throw _privateConstructorUsedError;
  bool get finished => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get finishedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GoalStepSummaryCopyWith<GoalStepSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoalStepSummaryCopyWith<$Res> {
  factory $GoalStepSummaryCopyWith(
          GoalStepSummary value, $Res Function(GoalStepSummary) then) =
      _$GoalStepSummaryCopyWithImpl<$Res, GoalStepSummary>;
  @useResult
  $Res call(
      {String id,
      int step,
      String description,
      DateTime createdAt,
      bool started,
      bool finished,
      DateTime? startedAt,
      DateTime? finishedAt});
}

/// @nodoc
class _$GoalStepSummaryCopyWithImpl<$Res, $Val extends GoalStepSummary>
    implements $GoalStepSummaryCopyWith<$Res> {
  _$GoalStepSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? step = null,
    Object? description = null,
    Object? createdAt = null,
    Object? started = null,
    Object? finished = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      step: null == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      started: null == started
          ? _value.started
          : started // ignore: cast_nullable_to_non_nullable
              as bool,
      finished: null == finished
          ? _value.finished
          : finished // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GoalStepSummaryImplCopyWith<$Res>
    implements $GoalStepSummaryCopyWith<$Res> {
  factory _$$GoalStepSummaryImplCopyWith(_$GoalStepSummaryImpl value,
          $Res Function(_$GoalStepSummaryImpl) then) =
      __$$GoalStepSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int step,
      String description,
      DateTime createdAt,
      bool started,
      bool finished,
      DateTime? startedAt,
      DateTime? finishedAt});
}

/// @nodoc
class __$$GoalStepSummaryImplCopyWithImpl<$Res>
    extends _$GoalStepSummaryCopyWithImpl<$Res, _$GoalStepSummaryImpl>
    implements _$$GoalStepSummaryImplCopyWith<$Res> {
  __$$GoalStepSummaryImplCopyWithImpl(
      _$GoalStepSummaryImpl _value, $Res Function(_$GoalStepSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? step = null,
    Object? description = null,
    Object? createdAt = null,
    Object? started = null,
    Object? finished = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
  }) {
    return _then(_$GoalStepSummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      step: null == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      started: null == started
          ? _value.started
          : started // ignore: cast_nullable_to_non_nullable
              as bool,
      finished: null == finished
          ? _value.finished
          : finished // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GoalStepSummaryImpl implements _GoalStepSummary {
  const _$GoalStepSummaryImpl(
      {required this.id,
      required this.step,
      required this.description,
      required this.createdAt,
      required this.started,
      required this.finished,
      this.startedAt,
      this.finishedAt});

  factory _$GoalStepSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoalStepSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final int step;
  @override
  final String description;
  @override
  final DateTime createdAt;
  @override
  final bool started;
  @override
  final bool finished;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? finishedAt;

  @override
  String toString() {
    return 'GoalStepSummary(id: $id, step: $step, description: $description, createdAt: $createdAt, started: $started, finished: $finished, startedAt: $startedAt, finishedAt: $finishedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoalStepSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.step, step) || other.step == step) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.started, started) || other.started == started) &&
            (identical(other.finished, finished) ||
                other.finished == finished) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, step, description, createdAt,
      started, finished, startedAt, finishedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GoalStepSummaryImplCopyWith<_$GoalStepSummaryImpl> get copyWith =>
      __$$GoalStepSummaryImplCopyWithImpl<_$GoalStepSummaryImpl>(
          this, _$identity);
}

abstract class _GoalStepSummary implements GoalStepSummary {
  const factory _GoalStepSummary(
      {required final String id,
      required final int step,
      required final String description,
      required final DateTime createdAt,
      required final bool started,
      required final bool finished,
      final DateTime? startedAt,
      final DateTime? finishedAt}) = _$GoalStepSummaryImpl;

  factory _GoalStepSummary.fromJson(Map<String, dynamic> json) =
      _$GoalStepSummaryImpl.fromJson;

  @override
  String get id;
  @override
  int get step;
  @override
  String get description;
  @override
  DateTime get createdAt;
  @override
  bool get started;
  @override
  bool get finished;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get finishedAt;
  @override
  @JsonKey(ignore: true)
  _$$GoalStepSummaryImplCopyWith<_$GoalStepSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

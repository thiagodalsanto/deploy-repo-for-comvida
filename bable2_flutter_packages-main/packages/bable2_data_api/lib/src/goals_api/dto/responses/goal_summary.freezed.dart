// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GoalSummary _$GoalSummaryFromJson(Map<String, dynamic> json) {
  return _GoalSummary.fromJson(json);
}

/// @nodoc
mixin _$GoalSummary {
  String get id => throw _privateConstructorUsedError;
  String get goal => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get finishedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GoalSummaryCopyWith<GoalSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoalSummaryCopyWith<$Res> {
  factory $GoalSummaryCopyWith(
          GoalSummary value, $Res Function(GoalSummary) then) =
      _$GoalSummaryCopyWithImpl<$Res, GoalSummary>;
  @useResult
  $Res call(
      {String id,
      String goal,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? finishedAt});
}

/// @nodoc
class _$GoalSummaryCopyWithImpl<$Res, $Val extends GoalSummary>
    implements $GoalSummaryCopyWith<$Res> {
  _$GoalSummaryCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GoalSummaryImplCopyWith<$Res>
    implements $GoalSummaryCopyWith<$Res> {
  factory _$$GoalSummaryImplCopyWith(
          _$GoalSummaryImpl value, $Res Function(_$GoalSummaryImpl) then) =
      __$$GoalSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String goal,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? finishedAt});
}

/// @nodoc
class __$$GoalSummaryImplCopyWithImpl<$Res>
    extends _$GoalSummaryCopyWithImpl<$Res, _$GoalSummaryImpl>
    implements _$$GoalSummaryImplCopyWith<$Res> {
  __$$GoalSummaryImplCopyWithImpl(
      _$GoalSummaryImpl _value, $Res Function(_$GoalSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? goal = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
  }) {
    return _then(_$GoalSummaryImpl(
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
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GoalSummaryImpl implements _GoalSummary {
  const _$GoalSummaryImpl(
      {required this.id,
      required this.goal,
      required this.createdAt,
      this.startedAt,
      this.finishedAt});

  factory _$GoalSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoalSummaryImplFromJson(json);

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
  String toString() {
    return 'GoalSummary(id: $id, goal: $goal, createdAt: $createdAt, startedAt: $startedAt, finishedAt: $finishedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoalSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, goal, createdAt, startedAt, finishedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GoalSummaryImplCopyWith<_$GoalSummaryImpl> get copyWith =>
      __$$GoalSummaryImplCopyWithImpl<_$GoalSummaryImpl>(this, _$identity);
}

abstract class _GoalSummary implements GoalSummary {
  const factory _GoalSummary(
      {required final String id,
      required final String goal,
      required final DateTime createdAt,
      final DateTime? startedAt,
      final DateTime? finishedAt}) = _$GoalSummaryImpl;

  factory _GoalSummary.fromJson(Map<String, dynamic> json) =
      _$GoalSummaryImpl.fromJson;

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
  @JsonKey(ignore: true)
  _$$GoalSummaryImplCopyWith<_$GoalSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

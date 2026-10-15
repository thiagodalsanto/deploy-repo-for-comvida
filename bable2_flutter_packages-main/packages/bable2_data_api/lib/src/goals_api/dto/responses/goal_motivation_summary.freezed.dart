// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_motivation_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GoalMotivationSummary _$GoalMotivationSummaryFromJson(
    Map<String, dynamic> json) {
  return _GoalMotivationSummary.fromJson(json);
}

/// @nodoc
mixin _$GoalMotivationSummary {
  String get id => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GoalMotivationSummaryCopyWith<GoalMotivationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoalMotivationSummaryCopyWith<$Res> {
  factory $GoalMotivationSummaryCopyWith(GoalMotivationSummary value,
          $Res Function(GoalMotivationSummary) then) =
      _$GoalMotivationSummaryCopyWithImpl<$Res, GoalMotivationSummary>;
  @useResult
  $Res call({String id, String description, DateTime createdAt});
}

/// @nodoc
class _$GoalMotivationSummaryCopyWithImpl<$Res,
        $Val extends GoalMotivationSummary>
    implements $GoalMotivationSummaryCopyWith<$Res> {
  _$GoalMotivationSummaryCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GoalMotivationSummaryImplCopyWith<$Res>
    implements $GoalMotivationSummaryCopyWith<$Res> {
  factory _$$GoalMotivationSummaryImplCopyWith(
          _$GoalMotivationSummaryImpl value,
          $Res Function(_$GoalMotivationSummaryImpl) then) =
      __$$GoalMotivationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String description, DateTime createdAt});
}

/// @nodoc
class __$$GoalMotivationSummaryImplCopyWithImpl<$Res>
    extends _$GoalMotivationSummaryCopyWithImpl<$Res,
        _$GoalMotivationSummaryImpl>
    implements _$$GoalMotivationSummaryImplCopyWith<$Res> {
  __$$GoalMotivationSummaryImplCopyWithImpl(_$GoalMotivationSummaryImpl _value,
      $Res Function(_$GoalMotivationSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? createdAt = null,
  }) {
    return _then(_$GoalMotivationSummaryImpl(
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
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GoalMotivationSummaryImpl implements _GoalMotivationSummary {
  const _$GoalMotivationSummaryImpl(
      {required this.id, required this.description, required this.createdAt});

  factory _$GoalMotivationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoalMotivationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String description;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'GoalMotivationSummary(id: $id, description: $description, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoalMotivationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, description, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GoalMotivationSummaryImplCopyWith<_$GoalMotivationSummaryImpl>
      get copyWith => __$$GoalMotivationSummaryImplCopyWithImpl<
          _$GoalMotivationSummaryImpl>(this, _$identity);
}

abstract class _GoalMotivationSummary implements GoalMotivationSummary {
  const factory _GoalMotivationSummary(
      {required final String id,
      required final String description,
      required final DateTime createdAt}) = _$GoalMotivationSummaryImpl;

  factory _GoalMotivationSummary.fromJson(Map<String, dynamic> json) =
      _$GoalMotivationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get description;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$GoalMotivationSummaryImplCopyWith<_$GoalMotivationSummaryImpl>
      get copyWith => throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ReminderSummary _$ReminderSummaryFromJson(Map<String, dynamic> json) {
  return _ReminderSummary.fromJson(json);
}

/// @nodoc
mixin _$ReminderSummary {
  String get id => throw _privateConstructorUsedError;
  ReminderCategory get category => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ReminderSummaryCopyWith<ReminderSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderSummaryCopyWith<$Res> {
  factory $ReminderSummaryCopyWith(
          ReminderSummary value, $Res Function(ReminderSummary) then) =
      _$ReminderSummaryCopyWithImpl<$Res, ReminderSummary>;
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ReminderSummaryCopyWithImpl<$Res, $Val extends ReminderSummary>
    implements $ReminderSummaryCopyWith<$Res> {
  _$ReminderSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ReminderCategory,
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
abstract class _$$ReminderSummaryImplCopyWith<$Res>
    implements $ReminderSummaryCopyWith<$Res> {
  factory _$$ReminderSummaryImplCopyWith(_$ReminderSummaryImpl value,
          $Res Function(_$ReminderSummaryImpl) then) =
      __$$ReminderSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ReminderSummaryImplCopyWithImpl<$Res>
    extends _$ReminderSummaryCopyWithImpl<$Res, _$ReminderSummaryImpl>
    implements _$$ReminderSummaryImplCopyWith<$Res> {
  __$$ReminderSummaryImplCopyWithImpl(
      _$ReminderSummaryImpl _value, $Res Function(_$ReminderSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ReminderSummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ReminderCategory,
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
class _$ReminderSummaryImpl implements _ReminderSummary {
  const _$ReminderSummaryImpl(
      {required this.id,
      required this.category,
      required this.createdAt,
      this.updatedAt});

  factory _$ReminderSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReminderSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final ReminderCategory category;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ReminderSummary(id: $id, category: $category, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, category, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderSummaryImplCopyWith<_$ReminderSummaryImpl> get copyWith =>
      __$$ReminderSummaryImplCopyWithImpl<_$ReminderSummaryImpl>(
          this, _$identity);
}

abstract class _ReminderSummary implements ReminderSummary {
  const factory _ReminderSummary(
      {required final String id,
      required final ReminderCategory category,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$ReminderSummaryImpl;

  factory _ReminderSummary.fromJson(Map<String, dynamic> json) =
      _$ReminderSummaryImpl.fromJson;

  @override
  String get id;
  @override
  ReminderCategory get category;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ReminderSummaryImplCopyWith<_$ReminderSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

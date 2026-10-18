// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_entry_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

DiaryEntrySummary _$DiaryEntrySummaryFromJson(Map<String, dynamic> json) {
  return _DiaryEntrySummary.fromJson(json);
}

/// @nodoc
mixin _$DiaryEntrySummary {
  String get id => throw _privateConstructorUsedError;
  DiaryEntryCategory get category => throw _privateConstructorUsedError;
  DiaryEntryType get type => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get entry => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DiaryEntrySummaryCopyWith<DiaryEntrySummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiaryEntrySummaryCopyWith<$Res> {
  factory $DiaryEntrySummaryCopyWith(
          DiaryEntrySummary value, $Res Function(DiaryEntrySummary) then) =
      _$DiaryEntrySummaryCopyWithImpl<$Res, DiaryEntrySummary>;
  @useResult
  $Res call(
      {String id,
      DiaryEntryCategory category,
      DiaryEntryType type,
      DateTime createdAt,
      String? entry,
      DateTime? updatedAt});
}

/// @nodoc
class _$DiaryEntrySummaryCopyWithImpl<$Res, $Val extends DiaryEntrySummary>
    implements $DiaryEntrySummaryCopyWith<$Res> {
  _$DiaryEntrySummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? type = null,
    Object? createdAt = null,
    Object? entry = freezed,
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
              as DiaryEntryCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DiaryEntryType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      entry: freezed == entry
          ? _value.entry
          : entry // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DiaryEntrySummaryImplCopyWith<$Res>
    implements $DiaryEntrySummaryCopyWith<$Res> {
  factory _$$DiaryEntrySummaryImplCopyWith(_$DiaryEntrySummaryImpl value,
          $Res Function(_$DiaryEntrySummaryImpl) then) =
      __$$DiaryEntrySummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DiaryEntryCategory category,
      DiaryEntryType type,
      DateTime createdAt,
      String? entry,
      DateTime? updatedAt});
}

/// @nodoc
class __$$DiaryEntrySummaryImplCopyWithImpl<$Res>
    extends _$DiaryEntrySummaryCopyWithImpl<$Res, _$DiaryEntrySummaryImpl>
    implements _$$DiaryEntrySummaryImplCopyWith<$Res> {
  __$$DiaryEntrySummaryImplCopyWithImpl(_$DiaryEntrySummaryImpl _value,
      $Res Function(_$DiaryEntrySummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? type = null,
    Object? createdAt = null,
    Object? entry = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$DiaryEntrySummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as DiaryEntryCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DiaryEntryType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      entry: freezed == entry
          ? _value.entry
          : entry // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntrySummaryImpl implements _DiaryEntrySummary {
  const _$DiaryEntrySummaryImpl(
      {required this.id,
      required this.category,
      required this.type,
      required this.createdAt,
      this.entry,
      this.updatedAt});

  factory _$DiaryEntrySummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiaryEntrySummaryImplFromJson(json);

  @override
  final String id;
  @override
  final DiaryEntryCategory category;
  @override
  final DiaryEntryType type;
  @override
  final DateTime createdAt;
  @override
  final String? entry;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'DiaryEntrySummary(id: $id, category: $category, type: $type, createdAt: $createdAt, entry: $entry, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntrySummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.entry, entry) || other.entry == entry) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, category, type, createdAt, entry, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntrySummaryImplCopyWith<_$DiaryEntrySummaryImpl> get copyWith =>
      __$$DiaryEntrySummaryImplCopyWithImpl<_$DiaryEntrySummaryImpl>(
          this, _$identity);
}

abstract class _DiaryEntrySummary implements DiaryEntrySummary {
  const factory _DiaryEntrySummary(
      {required final String id,
      required final DiaryEntryCategory category,
      required final DiaryEntryType type,
      required final DateTime createdAt,
      final String? entry,
      final DateTime? updatedAt}) = _$DiaryEntrySummaryImpl;

  factory _DiaryEntrySummary.fromJson(Map<String, dynamic> json) =
      _$DiaryEntrySummaryImpl.fromJson;

  @override
  String get id;
  @override
  DiaryEntryCategory get category;
  @override
  DiaryEntryType get type;
  @override
  DateTime get createdAt;
  @override
  String? get entry;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$DiaryEntrySummaryImplCopyWith<_$DiaryEntrySummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

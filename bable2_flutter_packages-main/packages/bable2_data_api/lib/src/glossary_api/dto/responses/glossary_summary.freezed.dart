// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'glossary_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GlossarySummary _$GlossarySummaryFromJson(Map<String, dynamic> json) {
  return _GlossarySummary.fromJson(json);
}

/// @nodoc
mixin _$GlossarySummary {
  String get id => throw _privateConstructorUsedError;
  String get term => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GlossarySummaryCopyWith<GlossarySummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GlossarySummaryCopyWith<$Res> {
  factory $GlossarySummaryCopyWith(
          GlossarySummary value, $Res Function(GlossarySummary) then) =
      _$GlossarySummaryCopyWithImpl<$Res, GlossarySummary>;
  @useResult
  $Res call({String id, String term, DateTime createdAt, DateTime? updatedAt});
}

/// @nodoc
class _$GlossarySummaryCopyWithImpl<$Res, $Val extends GlossarySummary>
    implements $GlossarySummaryCopyWith<$Res> {
  _$GlossarySummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? term = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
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
abstract class _$$GlossarySummaryImplCopyWith<$Res>
    implements $GlossarySummaryCopyWith<$Res> {
  factory _$$GlossarySummaryImplCopyWith(_$GlossarySummaryImpl value,
          $Res Function(_$GlossarySummaryImpl) then) =
      __$$GlossarySummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String term, DateTime createdAt, DateTime? updatedAt});
}

/// @nodoc
class __$$GlossarySummaryImplCopyWithImpl<$Res>
    extends _$GlossarySummaryCopyWithImpl<$Res, _$GlossarySummaryImpl>
    implements _$$GlossarySummaryImplCopyWith<$Res> {
  __$$GlossarySummaryImplCopyWithImpl(
      _$GlossarySummaryImpl _value, $Res Function(_$GlossarySummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? term = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$GlossarySummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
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
class _$GlossarySummaryImpl implements _GlossarySummary {
  const _$GlossarySummaryImpl(
      {required this.id,
      required this.term,
      required this.createdAt,
      this.updatedAt});

  factory _$GlossarySummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GlossarySummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String term;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'GlossarySummary(id: $id, term: $term, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GlossarySummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.term, term) || other.term == term) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, term, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GlossarySummaryImplCopyWith<_$GlossarySummaryImpl> get copyWith =>
      __$$GlossarySummaryImplCopyWithImpl<_$GlossarySummaryImpl>(
          this, _$identity);
}

abstract class _GlossarySummary implements GlossarySummary {
  const factory _GlossarySummary(
      {required final String id,
      required final String term,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$GlossarySummaryImpl;

  factory _GlossarySummary.fromJson(Map<String, dynamic> json) =
      _$GlossarySummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get term;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$GlossarySummaryImplCopyWith<_$GlossarySummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

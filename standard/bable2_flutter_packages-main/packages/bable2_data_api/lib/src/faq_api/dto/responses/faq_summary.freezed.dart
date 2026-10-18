// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'faq_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

FaqSummary _$FaqSummaryFromJson(Map<String, dynamic> json) {
  return _FaqSummary.fromJson(json);
}

/// @nodoc
mixin _$FaqSummary {
  String get id => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FaqSummaryCopyWith<FaqSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FaqSummaryCopyWith<$Res> {
  factory $FaqSummaryCopyWith(
          FaqSummary value, $Res Function(FaqSummary) then) =
      _$FaqSummaryCopyWithImpl<$Res, FaqSummary>;
  @useResult
  $Res call(
      {String id,
      int order,
      String question,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$FaqSummaryCopyWithImpl<$Res, $Val extends FaqSummary>
    implements $FaqSummaryCopyWith<$Res> {
  _$FaqSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? order = null,
    Object? question = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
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
abstract class _$$FaqSummaryImplCopyWith<$Res>
    implements $FaqSummaryCopyWith<$Res> {
  factory _$$FaqSummaryImplCopyWith(
          _$FaqSummaryImpl value, $Res Function(_$FaqSummaryImpl) then) =
      __$$FaqSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int order,
      String question,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$FaqSummaryImplCopyWithImpl<$Res>
    extends _$FaqSummaryCopyWithImpl<$Res, _$FaqSummaryImpl>
    implements _$$FaqSummaryImplCopyWith<$Res> {
  __$$FaqSummaryImplCopyWithImpl(
      _$FaqSummaryImpl _value, $Res Function(_$FaqSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? order = null,
    Object? question = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$FaqSummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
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
class _$FaqSummaryImpl implements _FaqSummary {
  const _$FaqSummaryImpl(
      {required this.id,
      required this.order,
      required this.question,
      required this.createdAt,
      this.updatedAt});

  factory _$FaqSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FaqSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final int order;
  @override
  final String question;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FaqSummary(id: $id, order: $order, question: $question, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FaqSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, order, question, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FaqSummaryImplCopyWith<_$FaqSummaryImpl> get copyWith =>
      __$$FaqSummaryImplCopyWithImpl<_$FaqSummaryImpl>(this, _$identity);
}

abstract class _FaqSummary implements FaqSummary {
  const factory _FaqSummary(
      {required final String id,
      required final int order,
      required final String question,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$FaqSummaryImpl;

  factory _FaqSummary.fromJson(Map<String, dynamic> json) =
      _$FaqSummaryImpl.fromJson;

  @override
  String get id;
  @override
  int get order;
  @override
  String get question;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$FaqSummaryImplCopyWith<_$FaqSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

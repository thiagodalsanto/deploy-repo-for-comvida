// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

LinkSummary _$LinkSummaryFromJson(Map<String, dynamic> json) {
  return _LinkSummary.fromJson(json);
}

/// @nodoc
mixin _$LinkSummary {
  String get id => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LinkSummaryCopyWith<LinkSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LinkSummaryCopyWith<$Res> {
  factory $LinkSummaryCopyWith(
          LinkSummary value, $Res Function(LinkSummary) then) =
      _$LinkSummaryCopyWithImpl<$Res, LinkSummary>;
  @useResult
  $Res call(
      {String id,
      int order,
      String title,
      String description,
      String url,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$LinkSummaryCopyWithImpl<$Res, $Val extends LinkSummary>
    implements $LinkSummaryCopyWith<$Res> {
  _$LinkSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? order = null,
    Object? title = null,
    Object? description = null,
    Object? url = null,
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
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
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
abstract class _$$LinkSummaryImplCopyWith<$Res>
    implements $LinkSummaryCopyWith<$Res> {
  factory _$$LinkSummaryImplCopyWith(
          _$LinkSummaryImpl value, $Res Function(_$LinkSummaryImpl) then) =
      __$$LinkSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int order,
      String title,
      String description,
      String url,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$LinkSummaryImplCopyWithImpl<$Res>
    extends _$LinkSummaryCopyWithImpl<$Res, _$LinkSummaryImpl>
    implements _$$LinkSummaryImplCopyWith<$Res> {
  __$$LinkSummaryImplCopyWithImpl(
      _$LinkSummaryImpl _value, $Res Function(_$LinkSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? order = null,
    Object? title = null,
    Object? description = null,
    Object? url = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$LinkSummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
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
class _$LinkSummaryImpl implements _LinkSummary {
  const _$LinkSummaryImpl(
      {required this.id,
      required this.order,
      required this.title,
      required this.description,
      required this.url,
      required this.createdAt,
      this.updatedAt});

  factory _$LinkSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LinkSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final int order;
  @override
  final String title;
  @override
  final String description;
  @override
  final String url;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'LinkSummary(id: $id, order: $order, title: $title, description: $description, url: $url, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LinkSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, order, title, description, url, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LinkSummaryImplCopyWith<_$LinkSummaryImpl> get copyWith =>
      __$$LinkSummaryImplCopyWithImpl<_$LinkSummaryImpl>(this, _$identity);
}

abstract class _LinkSummary implements LinkSummary {
  const factory _LinkSummary(
      {required final String id,
      required final int order,
      required final String title,
      required final String description,
      required final String url,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$LinkSummaryImpl;

  factory _LinkSummary.fromJson(Map<String, dynamic> json) =
      _$LinkSummaryImpl.fromJson;

  @override
  String get id;
  @override
  int get order;
  @override
  String get title;
  @override
  String get description;
  @override
  String get url;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$LinkSummaryImplCopyWith<_$LinkSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

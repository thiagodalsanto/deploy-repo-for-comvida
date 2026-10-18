// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gallery_entry_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GalleryEntrySummary _$GalleryEntrySummaryFromJson(Map<String, dynamic> json) {
  return _GalleryEntrySummary.fromJson(json);
}

/// @nodoc
mixin _$GalleryEntrySummary {
  String get id => throw _privateConstructorUsedError;
  FileDocument get file => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GalleryEntrySummaryCopyWith<GalleryEntrySummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GalleryEntrySummaryCopyWith<$Res> {
  factory $GalleryEntrySummaryCopyWith(
          GalleryEntrySummary value, $Res Function(GalleryEntrySummary) then) =
      _$GalleryEntrySummaryCopyWithImpl<$Res, GalleryEntrySummary>;
  @useResult
  $Res call(
      {String id,
      FileDocument file,
      DateTime createdAt,
      String? label,
      DateTime? updatedAt});

  $FileDocumentCopyWith<$Res> get file;
}

/// @nodoc
class _$GalleryEntrySummaryCopyWithImpl<$Res, $Val extends GalleryEntrySummary>
    implements $GalleryEntrySummaryCopyWith<$Res> {
  _$GalleryEntrySummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? file = null,
    Object? createdAt = null,
    Object? label = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      file: null == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as FileDocument,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $FileDocumentCopyWith<$Res> get file {
    return $FileDocumentCopyWith<$Res>(_value.file, (value) {
      return _then(_value.copyWith(file: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GalleryEntrySummaryImplCopyWith<$Res>
    implements $GalleryEntrySummaryCopyWith<$Res> {
  factory _$$GalleryEntrySummaryImplCopyWith(_$GalleryEntrySummaryImpl value,
          $Res Function(_$GalleryEntrySummaryImpl) then) =
      __$$GalleryEntrySummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      FileDocument file,
      DateTime createdAt,
      String? label,
      DateTime? updatedAt});

  @override
  $FileDocumentCopyWith<$Res> get file;
}

/// @nodoc
class __$$GalleryEntrySummaryImplCopyWithImpl<$Res>
    extends _$GalleryEntrySummaryCopyWithImpl<$Res, _$GalleryEntrySummaryImpl>
    implements _$$GalleryEntrySummaryImplCopyWith<$Res> {
  __$$GalleryEntrySummaryImplCopyWithImpl(_$GalleryEntrySummaryImpl _value,
      $Res Function(_$GalleryEntrySummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? file = null,
    Object? createdAt = null,
    Object? label = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$GalleryEntrySummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      file: null == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as FileDocument,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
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
class _$GalleryEntrySummaryImpl implements _GalleryEntrySummary {
  const _$GalleryEntrySummaryImpl(
      {required this.id,
      required this.file,
      required this.createdAt,
      this.label,
      this.updatedAt});

  factory _$GalleryEntrySummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GalleryEntrySummaryImplFromJson(json);

  @override
  final String id;
  @override
  final FileDocument file;
  @override
  final DateTime createdAt;
  @override
  final String? label;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'GalleryEntrySummary(id: $id, file: $file, createdAt: $createdAt, label: $label, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GalleryEntrySummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, file, createdAt, label, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GalleryEntrySummaryImplCopyWith<_$GalleryEntrySummaryImpl> get copyWith =>
      __$$GalleryEntrySummaryImplCopyWithImpl<_$GalleryEntrySummaryImpl>(
          this, _$identity);
}

abstract class _GalleryEntrySummary implements GalleryEntrySummary {
  const factory _GalleryEntrySummary(
      {required final String id,
      required final FileDocument file,
      required final DateTime createdAt,
      final String? label,
      final DateTime? updatedAt}) = _$GalleryEntrySummaryImpl;

  factory _GalleryEntrySummary.fromJson(Map<String, dynamic> json) =
      _$GalleryEntrySummaryImpl.fromJson;

  @override
  String get id;
  @override
  FileDocument get file;
  @override
  DateTime get createdAt;
  @override
  String? get label;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$GalleryEntrySummaryImplCopyWith<_$GalleryEntrySummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

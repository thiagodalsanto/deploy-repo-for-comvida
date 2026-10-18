// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

FileDocument _$FileDocumentFromJson(Map<String, dynamic> json) {
  return _FileDocument.fromJson(json);
}

/// @nodoc
mixin _$FileDocument {
  String get id => throw _privateConstructorUsedError;
  String get filename => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get originalFilename => throw _privateConstructorUsedError;
  String? get encoding => throw _privateConstructorUsedError;
  String? get mimetype => throw _privateConstructorUsedError;
  int? get size => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FileDocumentCopyWith<FileDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileDocumentCopyWith<$Res> {
  factory $FileDocumentCopyWith(
          FileDocument value, $Res Function(FileDocument) then) =
      _$FileDocumentCopyWithImpl<$Res, FileDocument>;
  @useResult
  $Res call(
      {String id,
      String filename,
      DateTime createdAt,
      String? originalFilename,
      String? encoding,
      String? mimetype,
      int? size,
      DateTime? updatedAt});
}

/// @nodoc
class _$FileDocumentCopyWithImpl<$Res, $Val extends FileDocument>
    implements $FileDocumentCopyWith<$Res> {
  _$FileDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? createdAt = null,
    Object? originalFilename = freezed,
    Object? encoding = freezed,
    Object? mimetype = freezed,
    Object? size = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      filename: null == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      originalFilename: freezed == originalFilename
          ? _value.originalFilename
          : originalFilename // ignore: cast_nullable_to_non_nullable
              as String?,
      encoding: freezed == encoding
          ? _value.encoding
          : encoding // ignore: cast_nullable_to_non_nullable
              as String?,
      mimetype: freezed == mimetype
          ? _value.mimetype
          : mimetype // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FileDocumentImplCopyWith<$Res>
    implements $FileDocumentCopyWith<$Res> {
  factory _$$FileDocumentImplCopyWith(
          _$FileDocumentImpl value, $Res Function(_$FileDocumentImpl) then) =
      __$$FileDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String filename,
      DateTime createdAt,
      String? originalFilename,
      String? encoding,
      String? mimetype,
      int? size,
      DateTime? updatedAt});
}

/// @nodoc
class __$$FileDocumentImplCopyWithImpl<$Res>
    extends _$FileDocumentCopyWithImpl<$Res, _$FileDocumentImpl>
    implements _$$FileDocumentImplCopyWith<$Res> {
  __$$FileDocumentImplCopyWithImpl(
      _$FileDocumentImpl _value, $Res Function(_$FileDocumentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? createdAt = null,
    Object? originalFilename = freezed,
    Object? encoding = freezed,
    Object? mimetype = freezed,
    Object? size = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$FileDocumentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      filename: null == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      originalFilename: freezed == originalFilename
          ? _value.originalFilename
          : originalFilename // ignore: cast_nullable_to_non_nullable
              as String?,
      encoding: freezed == encoding
          ? _value.encoding
          : encoding // ignore: cast_nullable_to_non_nullable
              as String?,
      mimetype: freezed == mimetype
          ? _value.mimetype
          : mimetype // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$FileDocumentImpl implements _FileDocument {
  const _$FileDocumentImpl(
      {required this.id,
      required this.filename,
      required this.createdAt,
      this.originalFilename,
      this.encoding,
      this.mimetype,
      this.size,
      this.updatedAt});

  factory _$FileDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileDocumentImplFromJson(json);

  @override
  final String id;
  @override
  final String filename;
  @override
  final DateTime createdAt;
  @override
  final String? originalFilename;
  @override
  final String? encoding;
  @override
  final String? mimetype;
  @override
  final int? size;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FileDocument(id: $id, filename: $filename, createdAt: $createdAt, originalFilename: $originalFilename, encoding: $encoding, mimetype: $mimetype, size: $size, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileDocumentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.originalFilename, originalFilename) ||
                other.originalFilename == originalFilename) &&
            (identical(other.encoding, encoding) ||
                other.encoding == encoding) &&
            (identical(other.mimetype, mimetype) ||
                other.mimetype == mimetype) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, filename, createdAt,
      originalFilename, encoding, mimetype, size, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FileDocumentImplCopyWith<_$FileDocumentImpl> get copyWith =>
      __$$FileDocumentImplCopyWithImpl<_$FileDocumentImpl>(this, _$identity);
}

abstract class _FileDocument implements FileDocument {
  const factory _FileDocument(
      {required final String id,
      required final String filename,
      required final DateTime createdAt,
      final String? originalFilename,
      final String? encoding,
      final String? mimetype,
      final int? size,
      final DateTime? updatedAt}) = _$FileDocumentImpl;

  factory _FileDocument.fromJson(Map<String, dynamic> json) =
      _$FileDocumentImpl.fromJson;

  @override
  String get id;
  @override
  String get filename;
  @override
  DateTime get createdAt;
  @override
  String? get originalFilename;
  @override
  String? get encoding;
  @override
  String? get mimetype;
  @override
  int? get size;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$FileDocumentImplCopyWith<_$FileDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

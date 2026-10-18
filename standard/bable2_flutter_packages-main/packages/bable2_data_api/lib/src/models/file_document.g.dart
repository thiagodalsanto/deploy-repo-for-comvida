// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FileDocumentImpl _$$FileDocumentImplFromJson(Map<String, dynamic> json) =>
    _$FileDocumentImpl(
      id: json['id'] as String,
      filename: json['filename'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      originalFilename: json['original_filename'] as String?,
      encoding: json['encoding'] as String?,
      mimetype: json['mimetype'] as String?,
      size: json['size'] as int?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

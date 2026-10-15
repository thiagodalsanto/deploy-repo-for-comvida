// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GalleryEntryImpl _$$GalleryEntryImplFromJson(Map<String, dynamic> json) =>
    _$GalleryEntryImpl(
      id: json['id'] as String,
      file: FileDocument.fromJson(json['file'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      label: json['label'] as String?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

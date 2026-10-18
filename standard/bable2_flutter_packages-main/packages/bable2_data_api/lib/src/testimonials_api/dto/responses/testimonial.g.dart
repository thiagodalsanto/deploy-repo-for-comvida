// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TestimonialImpl _$$TestimonialImplFromJson(Map<String, dynamic> json) =>
    _$TestimonialImpl(
      id: json['id'] as String,
      type: $enumDecode(_$TestimonialTypeEnumMap, json['type']),
      name: json['name'] as String,
      summary: json['summary'] as String,
      testimonial: json['testimonial'] as String,
      cover: FileDocument.fromJson(json['cover'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      age: json['age'] as int?,
      video: json['video'] == null
          ? null
          : FileDocument.fromJson(json['video'] as Map<String, dynamic>),
      audio: json['audio'] == null
          ? null
          : FileDocument.fromJson(json['audio'] as Map<String, dynamic>),
      isFavorite: json['is_favorite'] as bool?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

const _$TestimonialTypeEnumMap = {
  TestimonialType.survivor: 0,
  TestimonialType.caregiver: 1,
};

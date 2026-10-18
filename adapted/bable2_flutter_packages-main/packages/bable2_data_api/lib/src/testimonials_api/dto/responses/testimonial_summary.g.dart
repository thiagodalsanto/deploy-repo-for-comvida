// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TestimonialSummaryImpl _$$TestimonialSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$TestimonialSummaryImpl(
      id: json['id'] as String,
      type: $enumDecode(_$TestimonialTypeEnumMap, json['type']),
      name: json['name'] as String,
      summary: json['summary'] as String,
      cover: FileDocument.fromJson(json['cover'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      age: json['age'] as int?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

const _$TestimonialTypeEnumMap = {
  TestimonialType.survivor: 0,
  TestimonialType.caregiver: 1,
};

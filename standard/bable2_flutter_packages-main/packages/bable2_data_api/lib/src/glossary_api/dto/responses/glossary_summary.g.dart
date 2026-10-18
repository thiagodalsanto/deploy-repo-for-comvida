// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'glossary_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GlossarySummaryImpl _$$GlossarySummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$GlossarySummaryImpl(
      id: json['id'] as String,
      term: json['term'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

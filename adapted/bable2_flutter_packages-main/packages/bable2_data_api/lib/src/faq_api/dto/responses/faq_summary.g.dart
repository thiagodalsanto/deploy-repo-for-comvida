// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faq_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FaqSummaryImpl _$$FaqSummaryImplFromJson(Map<String, dynamic> json) =>
    _$FaqSummaryImpl(
      id: json['id'] as String,
      order: json['order'] as int,
      question: json['question'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

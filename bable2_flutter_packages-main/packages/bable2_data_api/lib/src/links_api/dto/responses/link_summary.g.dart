// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LinkSummaryImpl _$$LinkSummaryImplFromJson(Map<String, dynamic> json) =>
    _$LinkSummaryImpl(
      id: json['id'] as String,
      order: json['order'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      url: json['url'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

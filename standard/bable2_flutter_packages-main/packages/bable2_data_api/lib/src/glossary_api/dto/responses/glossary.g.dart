// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'glossary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GlossaryImpl _$$GlossaryImplFromJson(Map<String, dynamic> json) =>
    _$GlossaryImpl(
      id: json['id'] as String,
      term: json['term'] as String,
      definition: json['definition'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      externalResources: (json['external_resources'] as List<dynamic>)
          .map((e) =>
              GlossaryExternalResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

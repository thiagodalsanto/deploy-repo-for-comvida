// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_glossary_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListGlossaryOptionsImplToJson(
    _$ListGlossaryOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  writeNotNull('term', instance.term);
  return val;
}

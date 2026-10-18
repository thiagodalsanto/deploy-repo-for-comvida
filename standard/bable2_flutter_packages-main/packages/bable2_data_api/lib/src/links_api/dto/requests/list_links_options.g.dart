// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_links_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListLinksOptionsImplToJson(
    _$ListLinksOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  return val;
}

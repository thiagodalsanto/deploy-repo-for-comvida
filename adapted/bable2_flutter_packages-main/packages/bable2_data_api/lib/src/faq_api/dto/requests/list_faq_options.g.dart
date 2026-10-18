// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_faq_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListFaqOptionsImplToJson(
    _$ListFaqOptionsImpl instance) {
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

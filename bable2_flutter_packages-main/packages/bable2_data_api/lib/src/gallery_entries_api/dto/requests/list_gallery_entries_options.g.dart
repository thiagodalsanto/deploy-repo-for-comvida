// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_gallery_entries_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListGalleryEntriesOptionsImplToJson(
    _$ListGalleryEntriesOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  writeNotNull('label', instance.label);
  return val;
}

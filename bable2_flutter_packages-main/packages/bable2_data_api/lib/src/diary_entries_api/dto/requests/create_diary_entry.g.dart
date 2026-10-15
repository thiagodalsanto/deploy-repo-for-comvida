// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_diary_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$CreateDiaryEntryImplToJson(
    _$CreateDiaryEntryImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('notes', instance.notes);
  val['extra_fields'] = instance.extraFields.toJson();
  return val;
}

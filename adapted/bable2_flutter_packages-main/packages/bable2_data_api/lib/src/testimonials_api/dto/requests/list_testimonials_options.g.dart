// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_testimonials_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListTestimonialsOptionsImplToJson(
    _$ListTestimonialsOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('type', _$TestimonialTypeEnumMap[instance.type]);
  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  return val;
}

const _$TestimonialTypeEnumMap = {
  TestimonialType.survivor: 0,
  TestimonialType.caregiver: 1,
};

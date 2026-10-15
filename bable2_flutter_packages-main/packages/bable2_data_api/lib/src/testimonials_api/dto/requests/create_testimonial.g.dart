// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_testimonial.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$CreateTestimonialImplToJson(
    _$CreateTestimonialImpl instance) {
  final val = <String, dynamic>{
    'type': _$TestimonialTypeEnumMap[instance.type]!,
    'name': instance.name,
    'summary': instance.summary,
    'testimonial': instance.testimonial,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('age', instance.age);
  return val;
}

const _$TestimonialTypeEnumMap = {
  TestimonialType.survivor: 0,
  TestimonialType.caregiver: 1,
};

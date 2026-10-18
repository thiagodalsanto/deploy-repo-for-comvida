// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_testimonial.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$UpdateTestimonialImplToJson(
    _$UpdateTestimonialImpl instance) {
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
  writeNotNull('remove_video', instance.removeVideo);
  writeNotNull('remove_audio', instance.removeAudio);
  return val;
}

const _$TestimonialTypeEnumMap = {
  TestimonialType.survivor: 0,
  TestimonialType.caregiver: 1,
};

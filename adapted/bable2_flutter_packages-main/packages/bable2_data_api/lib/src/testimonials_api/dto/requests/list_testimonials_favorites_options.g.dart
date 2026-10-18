// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_testimonials_favorites_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListTestimonialsFavoritesOptionsImplToJson(
    _$ListTestimonialsFavoritesOptionsImpl instance) {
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

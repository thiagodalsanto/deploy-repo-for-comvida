// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$UpdateUserProfileImplToJson(
    _$UpdateUserProfileImpl instance) {
  final val = <String, dynamic>{
    'email': instance.email,
    'accepted_marketing': instance.acceptedMarketing,
    'name': instance.name,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('survivor', instance.survivor);
  return val;
}

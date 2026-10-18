// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: json['id'] as String,
      type: $enumDecode(_$UserTypeEnumMap, json['type']),
      email: json['email'] as String,
      acceptedMarketing: json['accepted_marketing'] as bool,
      name: json['name'] as String,
      survivor: json['survivor'] == null
          ? null
          : UserProfileSurvivor.fromJson(
              json['survivor'] as Map<String, dynamic>),
    );

const _$UserTypeEnumMap = {
  UserType.survivor: 0,
  UserType.caregiver: 1,
  UserType.professional: 2,
  UserType.admin: 3,
};

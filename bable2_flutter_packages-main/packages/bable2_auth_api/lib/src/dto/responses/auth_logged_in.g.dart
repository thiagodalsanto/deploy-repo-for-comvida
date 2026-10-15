// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_logged_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthLoggedInImpl _$$AuthLoggedInImplFromJson(Map<String, dynamic> json) =>
    _$AuthLoggedInImpl(
      userId: json['user_id'] as String,
      type: $enumDecode(_$UserTypeEnumMap, json['type']),
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      email: json['email'] as String?,
    );

const _$UserTypeEnumMap = {
  UserType.survivor: 0,
  UserType.caregiver: 1,
  UserType.professional: 2,
  UserType.admin: 3,
};

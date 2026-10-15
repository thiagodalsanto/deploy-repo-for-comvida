// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_survivor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GlossaryExternalResourceImpl _$$GlossaryExternalResourceImplFromJson(
        Map<String, dynamic> json) =>
    _$GlossaryExternalResourceImpl(
      ageGroup: $enumDecodeNullable(_$UserAgeGroupEnumMap, json['age_group']),
      gender: $enumDecodeNullable(_$UserGenderEnumMap, json['gender']),
      lastStroke:
          $enumDecodeNullable(_$SurvivorLastStrokeEnumMap, json['last_stroke']),
      moreThanOneStroke: json['more_than_one_stroke'] as bool?,
      autonomyLevel: $enumDecodeNullable(
          _$SurvivorAutonomyLevelEnumMap, json['autonomy_level']),
    );

Map<String, dynamic> _$$GlossaryExternalResourceImplToJson(
    _$GlossaryExternalResourceImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('age_group', _$UserAgeGroupEnumMap[instance.ageGroup]);
  writeNotNull('gender', _$UserGenderEnumMap[instance.gender]);
  writeNotNull('last_stroke', _$SurvivorLastStrokeEnumMap[instance.lastStroke]);
  writeNotNull('more_than_one_stroke', instance.moreThanOneStroke);
  writeNotNull(
      'autonomy_level', _$SurvivorAutonomyLevelEnumMap[instance.autonomyLevel]);
  return val;
}

const _$UserAgeGroupEnumMap = {
  UserAgeGroup.lessThan21: 0,
  UserAgeGroup.between21And30: 1,
  UserAgeGroup.between31And40: 2,
  UserAgeGroup.between41And50: 3,
  UserAgeGroup.between51And60: 4,
  UserAgeGroup.between61And70: 5,
  UserAgeGroup.between71And80: 6,
  UserAgeGroup.moreThan80: 7,
};

const _$UserGenderEnumMap = {
  UserGender.male: 0,
  UserGender.female: 1,
  UserGender.other: 2,
};

const _$SurvivorLastStrokeEnumMap = {
  SurvivorLastStroke.lessThan1Month: 0,
  SurvivorLastStroke.lessThan3Months: 1,
  SurvivorLastStroke.lessThan6Months: 2,
  SurvivorLastStroke.lessThan1Year: 3,
  SurvivorLastStroke.lessThan2Years: 4,
  SurvivorLastStroke.moreThan2Years: 5,
};

const _$SurvivorAutonomyLevelEnumMap = {
  SurvivorAutonomyLevel.symptomsWithoutSignificantDisability: 0,
  SurvivorAutonomyLevel.mildDisability: 1,
  SurvivorAutonomyLevel.moderateDisability: 2,
  SurvivorAutonomyLevel.majorDisability: 3,
  SurvivorAutonomyLevel.severeDisability: 4,
};

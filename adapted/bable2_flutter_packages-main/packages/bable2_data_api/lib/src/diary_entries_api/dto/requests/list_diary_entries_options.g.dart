// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_diary_entries_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListDiaryEntriesOptionsImplToJson(
    _$ListDiaryEntriesOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  writeNotNull('category', _$DiaryEntryCategoryEnumMap[instance.category]);
  writeNotNull('start_date', instance.startDate?.toIso8601String());
  writeNotNull('end_date', instance.endDate?.toIso8601String());
  return val;
}

const _$DiaryEntryCategoryEnumMap = {
  DiaryEntryCategory.conquest: 'conquest',
  DiaryEntryCategory.symptom: 'symptom',
  DiaryEntryCategory.speakingAbility: 'speakingAbility',
  DiaryEntryCategory.motorAbility: 'motorAbility',
  DiaryEntryCategory.goalStage: 'goalStage',
  DiaryEntryCategory.medicationIntake: 'medicationIntake',
  DiaryEntryCategory.bloodPressureMeasurement: 'bloodPressureMeasurement',
  DiaryEntryCategory.fatigueState: 'fatigueState',
  DiaryEntryCategory.recoveryProgress: 'recoveryProgress',
  DiaryEntryCategory.feeding: 'feeding',
  DiaryEntryCategory.healthQuestionnaire: 'healthQuestionnaire',
};

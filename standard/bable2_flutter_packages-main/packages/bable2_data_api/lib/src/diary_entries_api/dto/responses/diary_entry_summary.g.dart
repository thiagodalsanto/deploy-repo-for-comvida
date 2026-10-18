// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_entry_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiaryEntrySummaryImpl _$$DiaryEntrySummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$DiaryEntrySummaryImpl(
      id: json['id'] as String,
      category: $enumDecode(_$DiaryEntryCategoryEnumMap, json['category']),
      type: $enumDecode(_$DiaryEntryTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['created_at'] as String),
      entry: json['entry'] as String?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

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

const _$DiaryEntryTypeEnumMap = {
  DiaryEntryType.manual: 0,
  DiaryEntryType.reminder: 1,
  DiaryEntryType.goal: 2,
};

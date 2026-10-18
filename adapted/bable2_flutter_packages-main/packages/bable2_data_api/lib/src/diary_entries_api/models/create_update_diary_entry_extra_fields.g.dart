// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_update_diary_entry_extra_fields.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic>
    _$$CreateUpdateDiaryEntryExtraFieldsBloodPressureMeasurementImplToJson(
            _$CreateUpdateDiaryEntryExtraFieldsBloodPressureMeasurementImpl
                instance) =>
        <String, dynamic>{
          'systolic_blood_pressure_value': instance.systolicBloodPressureValue,
          'diastolic_blood_pressure_value':
              instance.diastolicBloodPressureValue,
          'category': instance.$type,
        };

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsConquestImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsConquestImpl instance) =>
    <String, dynamic>{
      'conquest': instance.conquest,
      'category': instance.$type,
    };

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsFatigueStateImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsFatigueStateImpl instance) =>
    <String, dynamic>{
      'fatigue_state': _$DiaryEntryFatigueStateEnumMap[instance.fatigueState]!,
      'category': instance.$type,
    };

const _$DiaryEntryFatigueStateEnumMap = {
  DiaryEntryFatigueState.notTired: 0,
  DiaryEntryFatigueState.littleTired: 1,
  DiaryEntryFatigueState.moderatelyTired: 2,
  DiaryEntryFatigueState.veryTired: 3,
  DiaryEntryFatigueState.deadTired: 4,
};

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsFeedingImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsFeedingImpl instance) =>
    <String, dynamic>{
      'feeding_difficulty':
          _$DiaryEntryFeedingDifficultyEnumMap[instance.feedingDifficulty]!,
      'category': instance.$type,
    };

const _$DiaryEntryFeedingDifficultyEnumMap = {
  DiaryEntryFeedingDifficulty.foodType: 0,
  DiaryEntryFeedingDifficulty.foodTexture: 1,
  DiaryEntryFeedingDifficulty.portionSize: 2,
  DiaryEntryFeedingDifficulty.swallowingPain: 2,
  DiaryEntryFeedingDifficulty.timeToEat: 4,
  DiaryEntryFeedingDifficulty.choking: 5,
};

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsGoalStageImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsGoalStageImpl instance) =>
    <String, dynamic>{
      'goal_id': instance.goalId,
      'goal_step_id': instance.goalStepId,
      'category': instance.$type,
    };

Map<String, dynamic>
    _$$CreateUpdateDiaryEntryExtraFieldsMedicationIntakeImplToJson(
            _$CreateUpdateDiaryEntryExtraFieldsMedicationIntakeImpl instance) =>
        <String, dynamic>{
          'drug_name': instance.drugName,
          'drug_taken': instance.drugTaken,
          'category': instance.$type,
        };

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsMotorAbilityImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsMotorAbilityImpl instance) =>
    <String, dynamic>{
      'category': instance.$type,
    };

Map<String, dynamic>
    _$$CreateUpdateDiaryEntryExtraFieldsRecoveryProgressImplToJson(
            _$CreateUpdateDiaryEntryExtraFieldsRecoveryProgressImpl instance) =>
        <String, dynamic>{
          'progress': instance.progress,
          'category': instance.$type,
        };

Map<String, dynamic>
    _$$CreateUpdateDiaryEntryExtraFieldsSpeakingAbilityImplToJson(
            _$CreateUpdateDiaryEntryExtraFieldsSpeakingAbilityImpl instance) =>
        <String, dynamic>{
          'category': instance.$type,
        };

Map<String, dynamic> _$$CreateUpdateDiaryEntryExtraFieldsSymptomImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsSymptomImpl instance) =>
    <String, dynamic>{
      'symptom': instance.symptom,
      'start_date': instance.startDate.toIso8601String(),
      'category': instance.$type,
    };

Map<String,
    dynamic> _$$CreateUpdateDiaryEntryExtraFieldsHealthQuestionnaireImplToJson(
        _$CreateUpdateDiaryEntryExtraFieldsHealthQuestionnaireImpl instance) =>
    <String, dynamic>{
      'question_one':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionOne]!,
      'question_two':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionTwo]!,
      'question_three': _$DiaryEntryHealthQuestionnaireOptionsEnumMap[
          instance.questionThree]!,
      'question_four':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionFour]!,
      'question_five':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionFive]!,
      'question_six':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionSix]!,
      'question_seven': _$DiaryEntryHealthQuestionnaireOptionsEnumMap[
          instance.questionSeven]!,
      'question_eight': _$DiaryEntryHealthQuestionnaireOptionsEnumMap[
          instance.questionEight]!,
      'question_nine':
          _$DiaryEntryHealthQuestionnaireOptionsEnumMap[instance.questionNine]!,
      'category': instance.$type,
    };

const _$DiaryEntryHealthQuestionnaireOptionsEnumMap = {
  DiaryEntryHealthQuestionnaireOptions.notAtAll: 0,
  DiaryEntryHealthQuestionnaireOptions.severalDays: 1,
  DiaryEntryHealthQuestionnaireOptions.moreThanHalfTheDays: 2,
  DiaryEntryHealthQuestionnaireOptions.nearlyEveryDay: 3,
};

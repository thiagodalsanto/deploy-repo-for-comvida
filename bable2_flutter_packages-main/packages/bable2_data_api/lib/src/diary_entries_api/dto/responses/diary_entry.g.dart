// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiaryEntryImpl _$$DiaryEntryImplFromJson(Map<String, dynamic> json) =>
    _$DiaryEntryImpl(
      id: json['id'] as String,
      category: $enumDecode(_$DiaryEntryCategoryEnumMap, json['category']),
      type: $enumDecode(_$DiaryEntryTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['created_at'] as String),
      notes: json['notes'] as String?,
      extraFields: json['extra_fields'] == null
          ? null
          : DiaryEntryExtraFields.fromJson(
              json['extra_fields'] as Map<String, dynamic>),
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => FileDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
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

_$DiaryEntryExtraFieldsBloodPressureMeasurementImpl
    _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl(
          systolicBloodPressureValue:
              (json['systolic_blood_pressure_value'] as num).toDouble(),
          diastolicBloodPressureValue:
              (json['diastolic_blood_pressure_value'] as num).toDouble(),
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsConquestImpl
    _$$DiaryEntryExtraFieldsConquestImplFromJson(Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsConquestImpl(
          conquest: json['conquest'] as String,
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsFatigueStateImpl
    _$$DiaryEntryExtraFieldsFatigueStateImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsFatigueStateImpl(
          fatigueState: $enumDecode(
              _$DiaryEntryFatigueStateEnumMap, json['fatigue_state']),
          $type: json['category'] as String?,
        );

const _$DiaryEntryFatigueStateEnumMap = {
  DiaryEntryFatigueState.notTired: 0,
  DiaryEntryFatigueState.littleTired: 1,
  DiaryEntryFatigueState.moderatelyTired: 2,
  DiaryEntryFatigueState.veryTired: 3,
  DiaryEntryFatigueState.deadTired: 4,
};

_$DiaryEntryExtraFieldsFeedingImpl _$$DiaryEntryExtraFieldsFeedingImplFromJson(
        Map<String, dynamic> json) =>
    _$DiaryEntryExtraFieldsFeedingImpl(
      feedingDifficulty: $enumDecode(
          _$DiaryEntryFeedingDifficultyEnumMap, json['feeding_difficulty']),
      $type: json['category'] as String?,
    );

const _$DiaryEntryFeedingDifficultyEnumMap = {
  DiaryEntryFeedingDifficulty.foodType: 0,
  DiaryEntryFeedingDifficulty.foodTexture: 1,
  DiaryEntryFeedingDifficulty.portionSize: 2,
  DiaryEntryFeedingDifficulty.swallowingPain: 2,
  DiaryEntryFeedingDifficulty.timeToEat: 4,
  DiaryEntryFeedingDifficulty.choking: 5,
};

_$DiaryEntryExtraFieldsGoalStageImpl
    _$$DiaryEntryExtraFieldsGoalStageImplFromJson(Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsGoalStageImpl(
          goalId: json['goal_id'] as String,
          goalStepId: json['goal_step_id'] as String,
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsMedicationIntakeImpl
    _$$DiaryEntryExtraFieldsMedicationIntakeImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsMedicationIntakeImpl(
          drugName: json['drug_name'] as String,
          drugTaken: json['drug_taken'] as bool?,
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsMotorAbilityImpl
    _$$DiaryEntryExtraFieldsMotorAbilityImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsMotorAbilityImpl(
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsRecoveryProgressImpl
    _$$DiaryEntryExtraFieldsRecoveryProgressImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsRecoveryProgressImpl(
          progress: json['progress'] as String,
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsSpeakingAbilityImpl
    _$$DiaryEntryExtraFieldsSpeakingAbilityImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsSpeakingAbilityImpl(
          $type: json['category'] as String?,
        );

_$DiaryEntryExtraFieldsSymptomImpl _$$DiaryEntryExtraFieldsSymptomImplFromJson(
        Map<String, dynamic> json) =>
    _$DiaryEntryExtraFieldsSymptomImpl(
      symptom: json['symptom'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      $type: json['category'] as String?,
    );

_$DiaryEntryExtraFieldsHealthQuestionnaireImpl
    _$$DiaryEntryExtraFieldsHealthQuestionnaireImplFromJson(
            Map<String, dynamic> json) =>
        _$DiaryEntryExtraFieldsHealthQuestionnaireImpl(
          questionOne: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_one']),
          questionTwo: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_two']),
          questionThree: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_three']),
          questionFour: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_four']),
          questionFive: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_five']),
          questionSix: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_six']),
          questionSeven: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_seven']),
          questionEight: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_eight']),
          questionNine: $enumDecode(
              _$DiaryEntryHealthQuestionnaireOptionsEnumMap,
              json['question_nine']),
          totalScore: json['total_score'] as int,
          depressionSeverity: $enumDecode(_$DiaryEntryDepressionSeverityEnumMap,
              json['depression_severity']),
          $type: json['category'] as String?,
        );

const _$DiaryEntryHealthQuestionnaireOptionsEnumMap = {
  DiaryEntryHealthQuestionnaireOptions.notAtAll: 0,
  DiaryEntryHealthQuestionnaireOptions.severalDays: 1,
  DiaryEntryHealthQuestionnaireOptions.moreThanHalfTheDays: 2,
  DiaryEntryHealthQuestionnaireOptions.nearlyEveryDay: 3,
};

const _$DiaryEntryDepressionSeverityEnumMap = {
  DiaryEntryDepressionSeverity.minimal: 0,
  DiaryEntryDepressionSeverity.mild: 1,
  DiaryEntryDepressionSeverity.moderate: 2,
  DiaryEntryDepressionSeverity.moderatelySevere: 3,
  DiaryEntryDepressionSeverity.severe: 4,
};

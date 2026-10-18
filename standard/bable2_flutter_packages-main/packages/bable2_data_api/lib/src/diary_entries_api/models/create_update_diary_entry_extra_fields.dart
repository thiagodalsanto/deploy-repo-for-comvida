import 'package:bable2_data_api/src/diary_entries_api/enums/enums.dart';
import 'package:bable2_data_api/src/diary_entries_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_update_diary_entry_extra_fields.freezed.dart';
part 'create_update_diary_entry_extra_fields.g.dart';

@Freezed(
  toJson: true,
  unionKey: 'category',
)
class CreateUpdateDiaryEntryExtraFields
    with _$CreateUpdateDiaryEntryExtraFields {
  @Implements<DiaryEntryBloodPressure>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.bloodPressureMeasurement({
    required double systolicBloodPressureValue,
    required double diastolicBloodPressureValue,
  }) = _CreateUpdateDiaryEntryExtraFieldsBloodPressureMeasurement;

  @Implements<DiaryEntryConquest>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.conquest({
    required String conquest,
  }) = _CreateUpdateDiaryEntryExtraFieldsConquest;

  @Implements<DiaryEntryFatigue>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.fatigueState({
    required DiaryEntryFatigueState fatigueState,
  }) = _CreateUpdateDiaryEntryExtraFieldsFatigueState;

  @Implements<DiaryEntryFeeding>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.feeding({
    required DiaryEntryFeedingDifficulty feedingDifficulty,
  }) = _CreateUpdateDiaryEntryExtraFieldsFeeding;

  @Implements<DiaryEntryGoalStage>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.goalStage({
    required String goalId,
    required String goalStepId,
  }) = _CreateUpdateDiaryEntryExtraFieldsGoalStage;

  @Implements<DiaryEntryMedicationIntake>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.medicationIntake({
    required String drugName,
    bool? drugTaken,
  }) = _CreateUpdateDiaryEntryExtraFieldsMedicationIntake;

  @Implements<DiaryEntryMotorAbility>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.motorAbility() =
      _CreateUpdateDiaryEntryExtraFieldsMotorAbility;

  @Implements<DiaryEntryRecoveryProgress>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.recoveryProgress({
    required String progress,
  }) = _CreateUpdateDiaryEntryExtraFieldsRecoveryProgress;

  @Implements<DiaryEntrySpeakingAbility>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.speakingAbility() =
      _CreateUpdateDiaryEntryExtraFieldsSpeakingAbility;

  @Implements<DiaryEntrySymptom>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.symptom({
    required String symptom,
    required DateTime startDate,
  }) = _CreateUpdateDiaryEntryExtraFieldsSymptom;

  @Implements<DiaryEntryHealthQuestionnaire>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateDiaryEntryExtraFields.healthQuestionnaire({
    required DiaryEntryHealthQuestionnaireOptions questionOne,
    required DiaryEntryHealthQuestionnaireOptions questionTwo,
    required DiaryEntryHealthQuestionnaireOptions questionThree,
    required DiaryEntryHealthQuestionnaireOptions questionFour,
    required DiaryEntryHealthQuestionnaireOptions questionFive,
    required DiaryEntryHealthQuestionnaireOptions questionSix,
    required DiaryEntryHealthQuestionnaireOptions questionSeven,
    required DiaryEntryHealthQuestionnaireOptions questionEight,
    required DiaryEntryHealthQuestionnaireOptions questionNine,
  }) = _CreateUpdateDiaryEntryExtraFieldsHealthQuestionnaire;
}

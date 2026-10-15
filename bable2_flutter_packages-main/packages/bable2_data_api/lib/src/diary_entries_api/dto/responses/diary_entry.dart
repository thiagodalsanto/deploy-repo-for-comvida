import 'package:bable2_data_api/src/diary_entries_api/enums/enums.dart';
import 'package:bable2_data_api/src/diary_entries_api/models/models.dart';
import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'diary_entry.freezed.dart';
part 'diary_entry.g.dart';

@Freezed(
  toJson: false,
  fromJson: true,
)
class DiaryEntry with _$DiaryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntry({
    required String id,
    required DiaryEntryCategory category,
    required DiaryEntryType type,
    required DateTime createdAt,
    String? notes,
    DiaryEntryExtraFields? extraFields,
    List<FileDocument>? attachments,
    DateTime? updatedAt,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(
    Map<String, dynamic> json,
  ) {
    if (json['extra_fields'] == null) {
      json['extra_fields'] = <String, dynamic>{};
    }
    // ignore: avoid_dynamic_calls
    json['extra_fields']['category'] = json['category'];
    return _$DiaryEntryFromJson(json);
  }
}

@Freezed(
  toJson: false,
  unionKey: 'category',
)
class DiaryEntryExtraFields with _$DiaryEntryExtraFields {
  @Implements<DiaryEntryBloodPressure>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.bloodPressureMeasurement({
    required double systolicBloodPressureValue,
    required double diastolicBloodPressureValue,
  }) = _DiaryEntryExtraFieldsBloodPressureMeasurement;

  @Implements<DiaryEntryConquest>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.conquest({
    required String conquest,
  }) = _DiaryEntryExtraFieldsConquest;

  @Implements<DiaryEntryFatigue>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.fatigueState({
    required DiaryEntryFatigueState fatigueState,
  }) = _DiaryEntryExtraFieldsFatigueState;

  @Implements<DiaryEntryFeeding>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.feeding({
    required DiaryEntryFeedingDifficulty feedingDifficulty,
  }) = _DiaryEntryExtraFieldsFeeding;

  @Implements<DiaryEntryGoalStage>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.goalStage({
    required String goalId,
    required String goalStepId,
  }) = _DiaryEntryExtraFieldsGoalStage;

  @Implements<DiaryEntryMedicationIntake>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.medicationIntake({
    required String drugName,
    bool? drugTaken,
  }) = _DiaryEntryExtraFieldsMedicationIntake;

  @Implements<DiaryEntryMotorAbility>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.motorAbility() =
      _DiaryEntryExtraFieldsMotorAbility;

  @Implements<DiaryEntryRecoveryProgress>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.recoveryProgress({
    required String progress,
  }) = _DiaryEntryExtraFieldsRecoveryProgress;

  @Implements<DiaryEntrySpeakingAbility>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.speakingAbility() =
      _DiaryEntryExtraFieldsSpeakingAbility;

  @Implements<DiaryEntrySymptom>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.symptom({
    required String symptom,
    required DateTime startDate,
  }) = _DiaryEntryExtraFieldsSymptom;

  @Implements<DiaryEntryHealthQuestionnaireResponse>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntryExtraFields.healthQuestionnaire({
    required DiaryEntryHealthQuestionnaireOptions questionOne,
    required DiaryEntryHealthQuestionnaireOptions questionTwo,
    required DiaryEntryHealthQuestionnaireOptions questionThree,
    required DiaryEntryHealthQuestionnaireOptions questionFour,
    required DiaryEntryHealthQuestionnaireOptions questionFive,
    required DiaryEntryHealthQuestionnaireOptions questionSix,
    required DiaryEntryHealthQuestionnaireOptions questionSeven,
    required DiaryEntryHealthQuestionnaireOptions questionEight,
    required DiaryEntryHealthQuestionnaireOptions questionNine,
    required int totalScore,
    required DiaryEntryDepressionSeverity depressionSeverity,
  }) = _DiaryEntryExtraFieldsHealthQuestionnaire;

  factory DiaryEntryExtraFields.fromJson(
    Map<String, Object?> json,
  ) =>
      _$DiaryEntryExtraFieldsFromJson(json);
}

import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:bable2_data_api/src/reminders_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder.freezed.dart';
part 'reminder.g.dart';

@Freezed(
  toJson: false,
  fromJson: true,
)
class Reminder with _$Reminder {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Reminder({
    required String id,
    required ReminderCategory category,
    required Set<ReminderWeekday> weekdays,
    required Set<int> time,
    required DateTime createdAt,
    ReminderExtraFields? extraFields,
    DateTime? updatedAt,
  }) = _Reminder;

  factory Reminder.fromJson(
    Map<String, dynamic> json,
  ) {
    if (json['extra_fields'] == null) {
      json['extra_fields'] = <String, dynamic>{};
    }
    // ignore: avoid_dynamic_calls
    json['extra_fields']['category'] = json['category'];
    return _$ReminderFromJson(json);
  }
}

@Freezed(
  toJson: false,
  unionKey: 'category',
)
class ReminderExtraFields with _$ReminderExtraFields {
  @Implements<ReminderMedicationIntake>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.medicationIntake({
    required String drugName,
    String? notes,
  }) = _ReminderExtraFieldsMedicationIntake;

  @Implements<ReminderBloodPressure>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.bloodPressureMeasurement() =
      _ReminderExtraFieldsBloodPressure;

  @Implements<ReminderFatigueState>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.fatigueState() =
      _ReminderExtraFieldsFatigueState;

  @Implements<ReminderRecoveryProgress>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.recoveryProgress() =
      _ReminderExtraFieldsRecoveryProgress;

  @Implements<ReminderFeeding>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.feeding() = _ReminderExtraFieldsFeeding;

  @Implements<ReminderDoctorAppointment>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.doctorAppointment({
    String? notes,
  }) = _ReminderExtraFieldsDoctorAppointment;

  @Implements<ReminderHealthQuestionnaire>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderExtraFields.healthQuestionnaire() =
      _ReminderExtraFieldsHealthQuestionnaire;

  factory ReminderExtraFields.fromJson(
    Map<String, Object?> json,
  ) =>
      _$ReminderExtraFieldsFromJson(json);
}

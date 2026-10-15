import 'package:bable2_data_api/src/reminders_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_update_reminder_extra_fields.freezed.dart';
part 'create_update_reminder_extra_fields.g.dart';

@Freezed(
  toJson: true,
  unionKey: 'category',
)
class CreateUpdateReminderExtraFields with _$CreateUpdateReminderExtraFields {
  @Implements<ReminderMedicationIntake>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.medicationIntake({
    required String drugName,
    String? notes,
  }) = _CreateUpdateReminderExtraFieldsMedicationIntake;

  @Implements<ReminderBloodPressure>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.bloodPressureMeasurement() =
      _CreateUpdateReminderExtraFieldsBloodPressure;

  @Implements<ReminderFatigueState>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.fatigueState() =
      _CreateUpdateReminderExtraFieldsFatigueState;

  @Implements<ReminderRecoveryProgress>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.recoveryProgress() =
      _CreateUpdateReminderExtraFieldsRecoveryProgress;

  @Implements<ReminderFeeding>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.feeding() =
      _CreateUpdateReminderExtraFieldsFeeding;

  @Implements<ReminderDoctorAppointment>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.doctorAppointment({
    String? notes,
  }) = _CreateUpdateReminderExtraFieldsDoctorAppointment;

  @Implements<ReminderHealthQuestionnaire>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createFactory: false,
  )
  const factory CreateUpdateReminderExtraFields.healthQuestionnaire() =
      _CreateUpdateReminderExtraFieldsHealthQuestionnaire;
}

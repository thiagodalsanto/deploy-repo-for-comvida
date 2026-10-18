// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReminderImpl _$$ReminderImplFromJson(Map<String, dynamic> json) =>
    _$ReminderImpl(
      id: json['id'] as String,
      category: $enumDecode(_$ReminderCategoryEnumMap, json['category']),
      weekdays: (json['weekdays'] as List<dynamic>)
          .map((e) => $enumDecode(_$ReminderWeekdayEnumMap, e))
          .toSet(),
      time: (json['time'] as List<dynamic>).map((e) => e as int).toSet(),
      createdAt: DateTime.parse(json['created_at'] as String),
      extraFields: json['extra_fields'] == null
          ? null
          : ReminderExtraFields.fromJson(
              json['extra_fields'] as Map<String, dynamic>),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

const _$ReminderCategoryEnumMap = {
  ReminderCategory.medicationIntake: 'medicationIntake',
  ReminderCategory.bloodPressureMeasurement: 'bloodPressureMeasurement',
  ReminderCategory.fatigueState: 'fatigueState',
  ReminderCategory.recoveryProgress: 'recoveryProgress',
  ReminderCategory.feeding: 'feeding',
  ReminderCategory.doctorAppointment: 'doctorAppointment',
  ReminderCategory.healthQuestionnaire: 'healthQuestionnaire',
};

const _$ReminderWeekdayEnumMap = {
  ReminderWeekday.sunday: 0,
  ReminderWeekday.monday: 1,
  ReminderWeekday.tuesday: 2,
  ReminderWeekday.wednesday: 3,
  ReminderWeekday.thursday: 4,
  ReminderWeekday.friday: 5,
  ReminderWeekday.saturday: 6,
};

_$ReminderExtraFieldsMedicationIntakeImpl
    _$$ReminderExtraFieldsMedicationIntakeImplFromJson(
            Map<String, dynamic> json) =>
        _$ReminderExtraFieldsMedicationIntakeImpl(
          drugName: json['drug_name'] as String,
          notes: json['notes'] as String?,
          $type: json['category'] as String?,
        );

_$ReminderExtraFieldsBloodPressureImpl
    _$$ReminderExtraFieldsBloodPressureImplFromJson(
            Map<String, dynamic> json) =>
        _$ReminderExtraFieldsBloodPressureImpl(
          $type: json['category'] as String?,
        );

_$ReminderExtraFieldsFatigueStateImpl
    _$$ReminderExtraFieldsFatigueStateImplFromJson(Map<String, dynamic> json) =>
        _$ReminderExtraFieldsFatigueStateImpl(
          $type: json['category'] as String?,
        );

_$ReminderExtraFieldsRecoveryProgressImpl
    _$$ReminderExtraFieldsRecoveryProgressImplFromJson(
            Map<String, dynamic> json) =>
        _$ReminderExtraFieldsRecoveryProgressImpl(
          $type: json['category'] as String?,
        );

_$ReminderExtraFieldsFeedingImpl _$$ReminderExtraFieldsFeedingImplFromJson(
        Map<String, dynamic> json) =>
    _$ReminderExtraFieldsFeedingImpl(
      $type: json['category'] as String?,
    );

_$ReminderExtraFieldsDoctorAppointmentImpl
    _$$ReminderExtraFieldsDoctorAppointmentImplFromJson(
            Map<String, dynamic> json) =>
        _$ReminderExtraFieldsDoctorAppointmentImpl(
          notes: json['notes'] as String?,
          $type: json['category'] as String?,
        );

_$ReminderExtraFieldsHealthQuestionnaireImpl
    _$$ReminderExtraFieldsHealthQuestionnaireImplFromJson(
            Map<String, dynamic> json) =>
        _$ReminderExtraFieldsHealthQuestionnaireImpl(
          $type: json['category'] as String?,
        );

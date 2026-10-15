// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReminderSummaryImpl _$$ReminderSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$ReminderSummaryImpl(
      id: json['id'] as String,
      category: $enumDecode(_$ReminderCategoryEnumMap, json['category']),
      createdAt: DateTime.parse(json['created_at'] as String),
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

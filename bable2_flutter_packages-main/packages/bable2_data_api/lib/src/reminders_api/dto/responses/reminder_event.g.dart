// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReminderEventImpl _$$ReminderEventImplFromJson(Map<String, dynamic> json) =>
    _$ReminderEventImpl(
      id: json['id'] as String,
      category: $enumDecode(_$ReminderCategoryEnumMap, json['category']),
      weekdays: (json['weekdays'] as List<dynamic>)
          .map((e) => $enumDecode(_$ReminderWeekdayEnumMap, e))
          .toSet(),
      time: (json['time'] as List<dynamic>).map((e) => e as int).toSet(),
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

const _$ReminderWeekdayEnumMap = {
  ReminderWeekday.sunday: 0,
  ReminderWeekday.monday: 1,
  ReminderWeekday.tuesday: 2,
  ReminderWeekday.wednesday: 3,
  ReminderWeekday.thursday: 4,
  ReminderWeekday.friday: 5,
  ReminderWeekday.saturday: 6,
};

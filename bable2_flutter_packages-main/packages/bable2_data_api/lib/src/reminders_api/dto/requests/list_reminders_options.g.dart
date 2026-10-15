// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_reminders_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$ListRemindersOptionsImplToJson(
    _$ListRemindersOptionsImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('limit', instance.limit);
  writeNotNull('page', instance.page);
  writeNotNull('offset', instance.offset);
  writeNotNull('category', _$ReminderCategoryEnumMap[instance.category]);
  return val;
}

const _$ReminderCategoryEnumMap = {
  ReminderCategory.medicationIntake: 'medicationIntake',
  ReminderCategory.bloodPressureMeasurement: 'bloodPressureMeasurement',
  ReminderCategory.fatigueState: 'fatigueState',
  ReminderCategory.recoveryProgress: 'recoveryProgress',
  ReminderCategory.feeding: 'feeding',
  ReminderCategory.doctorAppointment: 'doctorAppointment',
  ReminderCategory.healthQuestionnaire: 'healthQuestionnaire',
};

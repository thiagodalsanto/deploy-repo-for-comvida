// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_reminder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$$CreateReminderImplToJson(
        _$CreateReminderImpl instance) =>
    <String, dynamic>{
      'weekdays':
          instance.weekdays.map((e) => _$ReminderWeekdayEnumMap[e]!).toList(),
      'time': instance.time.toList(),
      'extra_fields': instance.extraFields.toJson(),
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

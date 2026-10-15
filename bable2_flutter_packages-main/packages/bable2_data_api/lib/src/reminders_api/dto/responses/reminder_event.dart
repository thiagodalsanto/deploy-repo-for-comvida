import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_event.freezed.dart';
part 'reminder_event.g.dart';

@Freezed(
  toJson: false,
)
class ReminderEvent with _$ReminderEvent {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderEvent({
    required String id,
    required ReminderCategory category,
    required Set<ReminderWeekday> weekdays,
    required Set<int> time,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ReminderEvent;

  factory ReminderEvent.fromJson(Map<String, Object?> json) =>
      _$ReminderEventFromJson(json);
}

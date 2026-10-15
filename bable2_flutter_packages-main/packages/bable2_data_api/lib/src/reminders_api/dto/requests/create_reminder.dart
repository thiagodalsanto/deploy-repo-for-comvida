import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:bable2_data_api/src/reminders_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_reminder.freezed.dart';
part 'create_reminder.g.dart';

@Freezed(
  toJson: true,
)
class CreateReminder with _$CreateReminder {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true,
  )
  const factory CreateReminder({
    required Set<ReminderWeekday> weekdays,
    required Set<int> time,
    required CreateUpdateReminderExtraFields extraFields,
  }) = _CreateReminder;
}

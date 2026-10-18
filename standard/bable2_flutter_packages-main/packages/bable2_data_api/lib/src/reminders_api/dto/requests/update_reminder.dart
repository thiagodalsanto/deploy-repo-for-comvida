import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:bable2_data_api/src/reminders_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_reminder.freezed.dart';
part 'update_reminder.g.dart';

@Freezed(
  toJson: true,
)
class UpdateReminder with _$UpdateReminder {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true,
  )
  const factory UpdateReminder({
    required Set<ReminderWeekday> weekdays,
    required Set<int> time,
    required CreateUpdateReminderExtraFields extraFields,
  }) = _UpdateReminder;
}

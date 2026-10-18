import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_summary.freezed.dart';
part 'reminder_summary.g.dart';

@Freezed(
  toJson: false,
)
class ReminderSummary with _$ReminderSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ReminderSummary({
    required String id,
    required ReminderCategory category,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ReminderSummary;

  factory ReminderSummary.fromJson(Map<String, Object?> json) =>
      _$ReminderSummaryFromJson(json);
}

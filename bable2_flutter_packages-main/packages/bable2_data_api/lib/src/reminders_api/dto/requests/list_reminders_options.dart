import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/reminders_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_reminders_options.freezed.dart';
part 'list_reminders_options.g.dart';

@Freezed(
  toJson: true,
)
class ListRemindersOptions with _$ListRemindersOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListRemindersOptions({
    int? limit,
    int? page,
    int? offset,

    // Specific to this class
    ReminderCategory? category,
  }) = _ListRemindersOptions;
}

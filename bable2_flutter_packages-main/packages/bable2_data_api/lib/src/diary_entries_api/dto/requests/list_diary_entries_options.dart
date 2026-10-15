import 'package:bable2_data_api/src/diary_entries_api/enums/enums.dart';
import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_diary_entries_options.freezed.dart';
part 'list_diary_entries_options.g.dart';

@Freezed(
  toJson: true,
)
class ListDiaryEntriesOptions with _$ListDiaryEntriesOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListDiaryEntriesOptions({
    int? limit,
    int? page,
    int? offset,

    // Specific to this class
    DiaryEntryCategory? category,
    DateTime? startDate,
    DateTime? endDate,
  }) = _ListDiaryEntriesOptions;
}

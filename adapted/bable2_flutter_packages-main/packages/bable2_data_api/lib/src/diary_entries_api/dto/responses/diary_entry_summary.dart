import 'package:bable2_data_api/src/diary_entries_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'diary_entry_summary.freezed.dart';
part 'diary_entry_summary.g.dart';

@Freezed(
  toJson: false,
)
class DiaryEntrySummary with _$DiaryEntrySummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory DiaryEntrySummary({
    required String id,
    required DiaryEntryCategory category,
    required DiaryEntryType type,
    required DateTime createdAt,
    String? entry,
    DateTime? updatedAt,
  }) = _DiaryEntrySummary;

  factory DiaryEntrySummary.fromJson(Map<String, Object?> json) =>
      _$DiaryEntrySummaryFromJson(json);
}

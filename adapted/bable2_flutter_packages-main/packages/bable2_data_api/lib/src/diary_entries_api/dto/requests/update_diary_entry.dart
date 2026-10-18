import 'package:bable2_data_api/src/diary_entries_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_diary_entry.freezed.dart';
part 'update_diary_entry.g.dart';

@Freezed(
  toJson: true,
)
class UpdateDiaryEntry with _$UpdateDiaryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true,
  )
  const factory UpdateDiaryEntry(
    String? notes,
    CreateUpdateDiaryEntryExtraFields extraFields,
  ) = _UpdateDiaryEntry;
}

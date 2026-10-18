import 'package:bable2_data_api/src/diary_entries_api/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_diary_entry.freezed.dart';
part 'create_diary_entry.g.dart';

@Freezed(
  toJson: true,
)
class CreateDiaryEntry with _$CreateDiaryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true,
  )
  const factory CreateDiaryEntry(
    String? notes,
    CreateUpdateDiaryEntryExtraFields extraFields,
  ) = _CreateDiaryEntry;
}

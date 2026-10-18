import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_goal_step_diary_entry.freezed.dart';
part 'create_goal_step_diary_entry.g.dart';

@Freezed(
  toJson: true,
)
class CreateGoalStepDiaryEntry with _$CreateGoalStepDiaryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGoalStepDiaryEntry({
    required String notes,
  }) = _CreateGoalStepDiaryEntry;
}

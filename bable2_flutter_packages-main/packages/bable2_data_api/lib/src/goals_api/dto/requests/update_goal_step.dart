import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_goal_step.freezed.dart';
part 'update_goal_step.g.dart';

@Freezed(
  toJson: true,
)
class UpdateGoalStep with _$UpdateGoalStep {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateGoalStep({
    required String description,
  }) = _UpdateGoalStep;
}

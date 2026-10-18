import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_goal_step.freezed.dart';
part 'create_goal_step.g.dart';

@Freezed(
  toJson: true,
)
class CreateGoalStep with _$CreateGoalStep {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGoalStep({
    required String description,
  }) = _CreateGoalStep;
}

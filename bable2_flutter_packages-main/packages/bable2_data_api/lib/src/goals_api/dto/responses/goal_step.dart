import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_step.freezed.dart';
part 'goal_step.g.dart';

@Freezed(
  toJson: false,
)
class GoalStep with _$GoalStep {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GoalStep({
    required String id,
    required int step,
    required String description,
    required DateTime createdAt,
    required bool started,
    required bool finished,
    required bool isFirstStep,
    required bool isLastStep,
    DateTime? startedAt,
    DateTime? finishedAt,
    DateTime? updatedAt,
  }) = _GoalStep;

  factory GoalStep.fromJson(Map<String, Object?> json) =>
      _$GoalStepFromJson(json);
}

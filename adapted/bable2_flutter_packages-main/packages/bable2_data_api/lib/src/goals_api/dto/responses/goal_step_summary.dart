import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_step_summary.freezed.dart';
part 'goal_step_summary.g.dart';

@Freezed(
  toJson: false,
)
class GoalStepSummary with _$GoalStepSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GoalStepSummary({
    required String id,
    required int step,
    required String description,
    required DateTime createdAt,
    required bool started,
    required bool finished,
    DateTime? startedAt,
    DateTime? finishedAt,
  }) = _GoalStepSummary;

  factory GoalStepSummary.fromJson(Map<String, Object?> json) =>
      _$GoalStepSummaryFromJson(json);
}

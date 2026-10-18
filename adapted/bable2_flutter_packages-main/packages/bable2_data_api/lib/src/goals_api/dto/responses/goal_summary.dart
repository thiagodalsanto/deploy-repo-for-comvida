import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_summary.freezed.dart';
part 'goal_summary.g.dart';

@Freezed(
  toJson: false,
)
class GoalSummary with _$GoalSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GoalSummary({
    required String id,
    required String goal,
    required DateTime createdAt,
    DateTime? startedAt,
    DateTime? finishedAt,
  }) = _GoalSummary;

  factory GoalSummary.fromJson(Map<String, Object?> json) =>
      _$GoalSummaryFromJson(json);
}

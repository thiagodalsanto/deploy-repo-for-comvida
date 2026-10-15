import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_motivation_summary.freezed.dart';
part 'goal_motivation_summary.g.dart';

@Freezed(
  toJson: false,
)
class GoalMotivationSummary with _$GoalMotivationSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GoalMotivationSummary({
    required String id,
    required String description,
    required DateTime createdAt,
  }) = _GoalMotivationSummary;

  factory GoalMotivationSummary.fromJson(Map<String, Object?> json) =>
      _$GoalMotivationSummaryFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal.freezed.dart';
part 'goal.g.dart';

@Freezed(
  toJson: false,
)
class Goal with _$Goal {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Goal({
    required String id,
    required String goal,
    required DateTime createdAt,
    DateTime? startedAt,
    DateTime? finishedAt,
    int? currentStep,
    String? currentStepDescription,
    int? achievedSteps,
    int? totalSteps,
    bool? hasNextStep,
    DateTime? updatedAt,
  }) = _Goal;

  factory Goal.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GoalFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_goal_motivation.freezed.dart';
part 'update_goal_motivation.g.dart';

@Freezed(
  toJson: true,
)
class UpdateGoalMotivation with _$UpdateGoalMotivation {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateGoalMotivation({
    required String description,
  }) = _UpdateGoalMotivation;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_goal_motivation.freezed.dart';
part 'create_goal_motivation.g.dart';

@Freezed(
  toJson: true,
)
class CreateGoalMotivation with _$CreateGoalMotivation {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGoalMotivation({
    required String description,
  }) = _CreateGoalMotivation;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_goal.freezed.dart';
part 'update_goal.g.dart';

@Freezed(
  toJson: true,
)
class UpdateGoal with _$UpdateGoal {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateGoal({
    required String goal,
  }) = _UpdateGoal;
}

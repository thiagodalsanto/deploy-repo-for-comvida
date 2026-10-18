import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_goal.freezed.dart';
part 'create_goal.g.dart';

@Freezed(
  toJson: true,
)
class CreateGoal with _$CreateGoal {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGoal({
    required String goal,
  }) = _CreateGoal;
}

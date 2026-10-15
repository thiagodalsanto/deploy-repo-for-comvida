import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_goal_steps_options.freezed.dart';
part 'list_goal_steps_options.g.dart';

@Freezed(
  toJson: true,
)
class ListGoalStepsOptions with _$ListGoalStepsOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListGoalStepsOptions({
    int? limit,
    int? page,
    int? offset,
  }) = _ListGoalStepsOptions;
}

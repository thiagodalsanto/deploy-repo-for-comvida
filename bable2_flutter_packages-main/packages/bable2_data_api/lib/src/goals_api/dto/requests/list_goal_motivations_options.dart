import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_goal_motivations_options.freezed.dart';
part 'list_goal_motivations_options.g.dart';

@Freezed(
  toJson: true,
)
class ListGoalMotivationsOptions with _$ListGoalMotivationsOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListGoalMotivationsOptions({
    int? limit,
    int? page,
    int? offset,
  }) = _ListGoalMotivationsOptions;
}

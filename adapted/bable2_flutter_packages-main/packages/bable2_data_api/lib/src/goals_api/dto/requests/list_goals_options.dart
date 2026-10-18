import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_goals_options.freezed.dart';
part 'list_goals_options.g.dart';

@Freezed(
  toJson: true,
)
class ListGoalsOptions with _$ListGoalsOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListGoalsOptions({
    int? limit,
    int? page,
    int? offset,

    // Specific to this class
    bool? onlyAchieved,
    DateTime? startDate,
    DateTime? endDate,
  }) = _ListGoalsOptions;
}

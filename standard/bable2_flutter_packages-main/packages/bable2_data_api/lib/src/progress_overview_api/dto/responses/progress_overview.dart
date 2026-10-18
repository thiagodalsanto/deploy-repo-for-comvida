import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_overview.freezed.dart';
part 'progress_overview.g.dart';

@Freezed(
  toJson: false,
)
class ProgressOverview with _$ProgressOverview {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory ProgressOverview({
    required int totalGoals,
    required int activeGoals,
    required int achievedGoals,
    required int totalReminders,
    required int monthDiaryEntries,
  }) = _ProgressOverview;

  factory ProgressOverview.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$ProgressOverviewFromJson(json);
}

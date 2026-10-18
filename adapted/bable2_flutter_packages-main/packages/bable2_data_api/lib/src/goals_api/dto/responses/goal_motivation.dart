import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_motivation.freezed.dart';
part 'goal_motivation.g.dart';

@Freezed(
  toJson: false,
)
class GoalMotivation with _$GoalMotivation {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GoalMotivation({
    required String id,
    required String description,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _GoalMotivation;

  factory GoalMotivation.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GoalMotivationFromJson(json);
}

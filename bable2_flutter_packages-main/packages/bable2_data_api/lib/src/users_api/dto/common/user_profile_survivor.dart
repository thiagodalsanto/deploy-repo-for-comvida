import 'package:bable2_data_api/src/users_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile_survivor.freezed.dart';
part 'user_profile_survivor.g.dart';

@freezed
class UserProfileSurvivor with _$UserProfileSurvivor {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
  )
  const factory UserProfileSurvivor({
    UserAgeGroup? ageGroup,
    UserGender? gender,
    SurvivorLastStroke? lastStroke,
    bool? moreThanOneStroke,
    SurvivorAutonomyLevel? autonomyLevel,
    // List<SurvivorDifficulty>? difficulties,
    // String? otherDifficulty,
  }) = _GlossaryExternalResource;

  factory UserProfileSurvivor.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$UserProfileSurvivorFromJson(json);
}

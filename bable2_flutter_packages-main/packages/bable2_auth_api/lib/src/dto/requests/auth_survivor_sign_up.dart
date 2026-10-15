import 'package:bable2_auth_api/src/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_survivor_sign_up.freezed.dart';
part 'auth_survivor_sign_up.g.dart';

@Freezed(
  toJson: true,
)
class AuthSurvivorSignUp with _$AuthSurvivorSignUp {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory AuthSurvivorSignUp({
    required String email,
    required String password,
    required bool acceptedMarketing,
    required String name,
    UserAgeGroup? ageGroup,
    UserGender? gender,
    SurvivorLastStroke? lastStroke,
    bool? moreThanOneStroke,
    SurvivorAutonomyLevel? autonomyLevel,
    // List<SurvivorDifficulty>? difficulties,
    // String? otherDifficulty,
  }) = _AuthSurvivorSignUp;
}

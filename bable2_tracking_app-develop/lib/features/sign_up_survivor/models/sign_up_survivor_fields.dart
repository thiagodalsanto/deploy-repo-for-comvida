import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/enums/survivor_more_than_one_stroke.dart';

class SignUpSurvivorFields {
  bool? privacy;
  bool? marketing;
  String? email;
  String? password;
  String? name;
  UserAgeGroup? ageGroup;
  UserGender? gender;
  SurvivorLastStroke? lastStroke;
  SurvivorMoreThanOneStroke? moreThanOneStroke;
  SurvivorAutonomyLevel? autonomyLevel;
  // List<SurvivorDifficulty>? difficulties;
  // String? otherDifficulty;
}

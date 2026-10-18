import 'package:bable2_data_api/src/users_api/enums/enums.dart';

abstract class SurvivorProfile {
  UserAgeGroup? get ageGroup;
  UserGender? get gender;
  SurvivorLastStroke? get lastStroke;
  bool? get moreThanOneStroke;
  SurvivorAutonomyLevel? get autonomyLevel;
  // List<SurvivorDifficulty>? get difficulties;
  // String? get otherDifficulty;
}

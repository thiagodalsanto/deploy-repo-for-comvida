import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/user_profile/enums/enums.dart';

class UserProfileFields {
  String? email;
  bool? acceptedMarketing;
  String? name;

  // Survivor fields
  UserAgeGroup? survivorAgeGroup;
  UserGender? survivorGender;
  SurvivorLastStroke? survivorLastStroke;
  SurvivorMoreThanOneStroke? survivorMoreThanOneStroke;
  SurvivorAutonomyLevel? survivorAutonomyLevel;
}

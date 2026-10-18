import 'package:bable2_data_api/src/users_api/dto/dto.dart';

export 'dto/dto.dart';
export 'enums/enums.dart';

abstract class UsersApi {
  const UsersApi();

  Future<UserProfile> getUserProfile();

  Future<UserProfile> updateUserProfile(UpdateUserProfile userProfile);
}

class UserEmailConflictException implements Exception {}

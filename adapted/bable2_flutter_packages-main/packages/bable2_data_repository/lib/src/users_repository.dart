import 'dart:io';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart';

class UsersRepository {
  const UsersRepository({
    required UsersApi usersApi,
  }) : _usersApi = usersApi;

  final UsersApi _usersApi;

  Future<UserProfile> getUserProfile() => _usersApi.getUserProfile();

  Future<UserProfile> updateUserProfile(
    UpdateUserProfile userProfile,
  ) async {
    try {
      return await _usersApi.updateUserProfile(userProfile);
    } on DioException catch (e) {
      if (e.response?.statusCode == HttpStatus.conflict) {
        throw UserEmailConflictException();
      }
      rethrow;
    }
  }
}

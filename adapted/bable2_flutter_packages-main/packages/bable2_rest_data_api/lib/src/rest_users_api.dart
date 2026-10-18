import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_users_api.g.dart';

@RestApi()
abstract class RestUsersApi extends UsersApi {
  factory RestUsersApi(Dio dio, {required String baseUrl}) = _RestUsersApi;

  @override
  @GET('/users')
  Future<UserProfile> getUserProfile();

  @override
  @PUT('/users')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<UserProfile> updateUserProfile(
    @Body() UpdateUserProfile userProfile,
  );
}

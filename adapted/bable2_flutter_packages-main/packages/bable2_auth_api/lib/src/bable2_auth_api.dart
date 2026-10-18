import 'package:bable2_auth_api/src/dto/dto.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'bable2_auth_api.g.dart';

@RestApi()
abstract class Bable2AuthApi {
  factory Bable2AuthApi(Dio dio, {required String baseUrl}) = _Bable2AuthApi;

  @POST('/survivor-sign-up')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<AuthLoggedIn> survivorSignUp(
    @Body() AuthSurvivorSignUp authSurvivorSignUp,
  );

  @POST('/caregiver-sign-up')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<AuthLoggedIn> caregiverSignUp(
    @Body() AuthCaregiverSignUp authCaregiverSignUp,
  );

  @POST('/login')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<AuthLoggedIn> login(@Body() AuthLogin authLogin);

  @POST('/refresh')
  Future<AuthLoggedIn> refreshTokens({
    @Header('Authorization') required String refreshToken,
  });

  @POST('/logout')
  Future<void> logout();
}

class AuthInvalidCredentialsException implements Exception {}

class AuthEmailConflictException implements Exception {}

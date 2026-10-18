import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_glossary_api.g.dart';

@RestApi()
abstract class RestGlossaryApi extends GlossaryApi {
  factory RestGlossaryApi(Dio dio, {required String baseUrl}) =
      _RestGlossaryApi;

  @override
  @GET('/glossary')
  Future<PaginateResult<GlossarySummary>> getGlossaries(
    @Queries() ListGlossaryOptions options,
  );

  @override
  @GET('/glossary/{id}')
  Future<Glossary> getGlossary(@Path() String id);

  @override
  @POST('/glossary')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Glossary> createGlossary(@Body() CreateGlossary glossary);

  @override
  @PUT('/glossary/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Glossary> updateGlossary(
    @Path() String id,
    @Body() UpdateGlossary glossary,
  );

  @override
  @DELETE('/glossary/{id}')
  Future<void> deleteGlossary(@Path() String id);
}

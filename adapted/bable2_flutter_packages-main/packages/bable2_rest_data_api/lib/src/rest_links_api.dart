import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_links_api.g.dart';

@RestApi()
abstract class RestLinksApi extends LinksApi {
  factory RestLinksApi(Dio dio, {required String baseUrl}) = _RestLinksApi;

  @override
  @GET('/links')
  Future<PaginateResult<LinkSummary>> getLinks(
    @Queries() ListLinksOptions options,
  );

  @override
  @GET('/links/{id}')
  Future<Link> getLink(@Path() String id);

  @override
  @POST('/links')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Link> createLink(@Body() CreateLink link);

  @override
  @PUT('/links/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Link> updateLink(
    @Path() String id,
    @Body() UpdateLink link,
  );

  @override
  @DELETE('/links/{id}')
  Future<void> deleteLink(@Path() String id);
}

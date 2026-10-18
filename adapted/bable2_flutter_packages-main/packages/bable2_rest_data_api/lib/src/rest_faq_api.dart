import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_faq_api.g.dart';

@RestApi()
abstract class RestFaqApi extends FaqApi {
  factory RestFaqApi(Dio dio, {required String baseUrl}) = _RestFaqApi;

  @override
  @GET('/faq')
  Future<PaginateResult<FaqSummary>> getFaqs(
    @Queries() ListFaqOptions options,
  );

  @override
  @GET('/faq/{id}')
  Future<Faq> getFaq(@Path() String id);

  @override
  @POST('/faq')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Faq> createFaq(@Body() CreateFaq faq);

  @override
  @PUT('/faq/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Faq> updateFaq(
    @Path() String id,
    @Body() UpdateFaq faq,
  );

  @override
  @DELETE('/faq/{id}')
  Future<void> deleteFaq(@Path() String id);
}

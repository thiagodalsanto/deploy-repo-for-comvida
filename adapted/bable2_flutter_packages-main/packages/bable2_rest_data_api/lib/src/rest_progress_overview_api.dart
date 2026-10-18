import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_progress_overview_api.g.dart';

@RestApi()
abstract class RestProgressOverviewApi extends ProgressOverviewApi {
  factory RestProgressOverviewApi(Dio dio, {required String baseUrl}) =
      _RestProgressOverviewApi;

  @override
  @GET('/progress-overview')
  Future<ProgressOverview> getOverview();
}

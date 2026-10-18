import 'package:bable2_data_api/bable2_data_api.dart';

class ProgressOverviewRepository {
  const ProgressOverviewRepository({
    required ProgressOverviewApi progressOverviewApi,
  }) : _progressOverviewApi = progressOverviewApi;

  final ProgressOverviewApi _progressOverviewApi;

  Future<ProgressOverview> getOverview() => _progressOverviewApi.getOverview();
}

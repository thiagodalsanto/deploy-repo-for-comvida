import 'package:bable2_data_api/src/progress_overview_api/dto/dto.dart';

export 'dto/dto.dart';

abstract class ProgressOverviewApi {
  const ProgressOverviewApi();

  Future<ProgressOverview> getOverview();
}

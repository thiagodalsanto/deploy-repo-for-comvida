import 'package:bable2_tracking_app/app/app.dart';
import 'package:bable2_tracking_app/bootstrap.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';

void main() {
  const apiUrl = 'https://carpoolingby.ips.pt/bable2/api';
  const staticFilesUrl = 'https://carpoolingby.ips.pt/bable2/api/uploads';

  final environmentRepository = EnvironmentRepository(
    apiUrl: apiUrl,
    staticFilesUrl: staticFilesUrl,
  );

  bootstrap(() => App(environmentRepository: environmentRepository));
}

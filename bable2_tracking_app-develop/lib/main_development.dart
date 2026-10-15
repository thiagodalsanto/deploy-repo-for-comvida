import 'dart:io';

import 'package:bable2_tracking_app/app/app.dart';
import 'package:bable2_tracking_app/bootstrap.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';

void main() {
  const apiUrl =
      bool.hasEnvironment('API_URL') ? String.fromEnvironment('API_URL') : null;
  const staticFilesUrl = bool.hasEnvironment('STATIC_FILES_URL')
      ? String.fromEnvironment('STATIC_FILES_URL')
      : null;

  final environmentRepository = EnvironmentRepository(
    apiUrl: apiUrl ?? virtualLocalHostname(),
    staticFilesUrl: staticFilesUrl ?? '${virtualLocalHostname()}/uploads',
  );

  bootstrap(() => App(environmentRepository: environmentRepository));
}

String virtualLocalHostname() {
  const port = '55000';

  if (Platform.isAndroid) {
    return 'http://10.0.2.2:$port';
  } else {
    return 'http://127.0.0.1:$port';
  }
}

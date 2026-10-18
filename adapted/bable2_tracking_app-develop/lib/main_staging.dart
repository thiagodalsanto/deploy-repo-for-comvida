// ignore_for_file: avoid_print

import 'package:bable2_tracking_app/app/app.dart';
import 'package:bable2_tracking_app/bootstrap.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';
import 'package:http/http.dart' as http;

void main() async {
  const apiUrl = 'https://bable2.ignorelist.com/api';
  const staticFilesUrl = 'https://bable2.ignorelist.com/api/uploads';

  final response = await http.get(Uri.parse(apiUrl));

  print('Status: ${response.statusCode}');
  print(response.body);

  final environmentRepository = EnvironmentRepository(apiUrl: apiUrl, staticFilesUrl: staticFilesUrl);
  print(environmentRepository.apiUrl);
  print(environmentRepository.apiEndpoint);
  print(environmentRepository.staticFilesUrl);

  bootstrap(() => App(environmentRepository: environmentRepository));
}

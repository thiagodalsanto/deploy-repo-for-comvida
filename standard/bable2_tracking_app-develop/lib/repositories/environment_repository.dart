class EnvironmentRepository {
  EnvironmentRepository({
    required this.apiUrl,
    required this.staticFilesUrl,
    this.apiVersion = 'v0.1',
  }) : apiEndpoint = '$apiUrl/$apiVersion';

  final String apiVersion;
  final String apiUrl;
  final String apiEndpoint;
  final String staticFilesUrl;
}

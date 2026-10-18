import 'dart:io';

import 'package:bable2_tracking_app/repositories/environment_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

final Map<String, Future<File>> _mediaFileDownloads = {};

String testimonialMediaUrl(BuildContext context, String filename) {
  final baseUrl = context.read<EnvironmentRepository>().staticFilesUrl;
  final normalizedBaseUrl = baseUrl.replaceFirst(RegExp(r'/+$'), '');
  final normalizedFilename = filename.replaceFirst(RegExp(r'^/+'), '');

  return '$normalizedBaseUrl/$normalizedFilename';
}

Future<File> testimonialMediaFile(BuildContext context, String filename) {
  final url = testimonialMediaUrl(context, filename);
  final cachedDownload = _mediaFileDownloads[url];
  if (cachedDownload != null) return cachedDownload;

  final dio = context.read<Dio>();
  late final Future<File> download;
  download =
      () async {
        final temporaryDirectory = await getTemporaryDirectory();
        final safeFilename = Uri.encodeComponent(
          filename.replaceAll(RegExp(r'[/\\]'), '_'),
        );
        final file = File(
          '${temporaryDirectory.path}/testimonial_${url.hashCode}_$safeFilename',
        );

        if (await file.exists() && await file.length() > 0) return file;

        await dio.download(url, file.path, deleteOnError: true);
        return file;
      }().catchError((Object error, StackTrace stackTrace) {
        if (identical(_mediaFileDownloads[url], download)) {
          _mediaFileDownloads.remove(url);
        }
        Error.throwWithStackTrace(error, stackTrace);
      });

  _mediaFileDownloads[url] = download;
  return download;
}

class TestimonialMediaImage extends StatelessWidget {
  const TestimonialMediaImage({
    required this.filename,
    required this.height,
    super.key,
    this.fit = BoxFit.cover,
  });

  final String filename;
  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Image.network(
        testimonialMediaUrl(context, filename),
        width: double.infinity,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            const Center(child: Icon(Icons.image_not_supported)),
      );
    }

    return FutureBuilder<File>(
      future: testimonialMediaFile(context, filename),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Icon(Icons.image_not_supported));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        return Image.file(
          snapshot.data!,
          width: double.infinity,
          height: height,
          fit: fit,
          errorBuilder: (context, error, stackTrace) =>
              const Center(child: Icon(Icons.image_not_supported)),
        );
      },
    );
  }
}

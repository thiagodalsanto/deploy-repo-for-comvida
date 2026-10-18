import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

Widget markdownImageBuilder({
  required BuildContext context,
  required Uri uri,
  String? title,
  String? alt,
  String? apiEndpoint,
}) {
  final theme = Theme.of(context);

  String src;
  if (uri.scheme == 'gallery') {
    assert(
      apiEndpoint != null,
      'apiEndpoint is required for gallery images',
    );
    src = '$apiEndpoint/gallery-entries/${uri.host}/file';
  } else {
    src = uri.toString();
  }

  return Padding(
    padding: const EdgeInsets.all(8),
    child: Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Semantics(
          label: alt,
          child: CachedNetworkImage(
            imageUrl: src,
            width: double.infinity,
            fit: BoxFit.cover,
            progressIndicatorBuilder: (context, url, downloadProgress) => SizedBox(
              height: 150,
              child: Card(
                margin: EdgeInsets.zero,
                shape: const RoundedRectangleBorder(),
                child: Center(
                  child: CircularProgressIndicator(
                    value: downloadProgress.progress,
                  ),
                ),
              ),
            ),
            errorWidget: (context, url, error) => const SizedBox(
              height: 150,
              child: Card(
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(),
                child: Center(
                  child: Icon(Icons.image_not_supported),
                ),
              ),
            ),
          ),
        ),
        if (title != null)
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.black.withOpacity(0.6),
            width: double.infinity,
            child: Center(
              child: Text(
                title,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.fade,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

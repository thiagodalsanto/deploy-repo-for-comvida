import 'package:cached_network_image/cached_network_image.dart';
import 'package:cross_file/cross_file.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/material.dart';

class ImageFilePreview extends StatefulWidget {
  const ImageFilePreview({
    required this.file,
    super.key,
    this.emptyImageSrc,
    this.imageWidth = 240,
    this.imageHeight = 240,
    this.backgroundColor = Colors.blue,
    this.foregroundColor = Colors.white,
    this.textStyle = const TextStyle(fontSize: 16),
  });

  final XFile? file;
  final String? emptyImageSrc;
  final double imageWidth;
  final double imageHeight;
  final Color backgroundColor;
  final Color foregroundColor;
  final TextStyle textStyle;

  @override
  State<ImageFilePreview> createState() => _ImageFilePreviewState();
}

class _ImageFilePreviewState extends State<ImageFilePreview> {
  int? fileSize;

  @override
  void initState() {
    calculateFileSize();

    super.initState();
  }

  @override
  void didUpdateWidget(ImageFilePreview oldWidget) {
    calculateFileSize();

    super.didUpdateWidget(oldWidget);
  }

  Future<void> calculateFileSize() async {
    if (widget.file == null) return;

    final size = await widget.file!.length();
    setState(() {
      fileSize = size;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildImage(),
        const SizedBox(height: 8),
        if (widget.file != null) buildFileDetails(widget.file!),
      ],
    );
  }

  Widget buildImage() {
    if (widget.file == null) return buildEmptyFileImage();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        widget.file!.path,
        width: widget.imageWidth,
        height: widget.imageHeight,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => buildEmptyFile(),
      ),
    );
  }

  Widget buildEmptyFileImage() {
    if (widget.emptyImageSrc == null) return buildEmptyFile();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: CachedNetworkImage(
        imageUrl: widget.emptyImageSrc!,
        width: widget.imageWidth,
        height: widget.imageHeight,
        fit: BoxFit.cover,
        progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(
            value: downloadProgress.progress,
          ),
        ),
        errorWidget: (context, url, error) => buildEmptyFile(),
      ),
    );
  }

  Widget buildEmptyFile() => Container(
        width: widget.imageWidth,
        height: widget.imageHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withOpacity(0.4),
            width: 4,
          ),
          color: Colors.blue.shade300,
        ),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: FittedBox(
            child: Icon(
              Icons.image_not_supported,
              color: widget.foregroundColor,
            ),
          ),
        ),
      );

  Widget buildFileDetails(XFile file) {
    return Container(
      margin: const EdgeInsets.only(left: 24),
      child: Column(
        children: [
          Text(
            file.name,
            style: widget.textStyle.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (file.mimeType != null) ...[
            const SizedBox(height: 8),
            Text(file.mimeType!, style: widget.textStyle),
          ],
          if (fileSize != null) ...[
            const SizedBox(height: 8),
            Text(
              filesize(fileSize),
              style: widget.textStyle,
            ),
          ],
        ],
      ),
    );
  }
}

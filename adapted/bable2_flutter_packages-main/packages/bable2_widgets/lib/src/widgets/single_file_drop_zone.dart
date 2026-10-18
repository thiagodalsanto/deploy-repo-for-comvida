import 'dart:developer';

import 'package:bable2_widgets/src/enums/enums.dart';
import 'package:cross_file/cross_file.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:mime/mime.dart';

class SingleFileDropZone extends StatefulWidget {
  const SingleFileDropZone({
    required this.onPickedFile,
    super.key,
    this.acceptFileType = AcceptFileType.any,
    this.dropFileHereText = 'Drop a file here...',
    this.browseFiles = 'Browse files',
    this.pickFileError = 'Could not pick selected file',
    this.fileTypeNotAcceptedError = 'File type not accepted',
    this.backgroundColor = Colors.blue,
    this.foregroundColor = Colors.white,
    this.draggingColor = Colors.green,
    this.textStyle = const TextStyle(fontSize: 22),
  });

  final ValueChanged<XFile> onPickedFile;
  final AcceptFileType acceptFileType;
  final String dropFileHereText;
  final String browseFiles;
  final String pickFileError;
  final String fileTypeNotAcceptedError;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color draggingColor;
  final TextStyle textStyle;

  @override
  State<SingleFileDropZone> createState() => _SingleFileDropZoneState();
}

class _SingleFileDropZoneState extends State<SingleFileDropZone> {
  bool _isDragging = false;

  Future<void> pickFile() async {
    final theme = Theme.of(context);

    try {
      final pickFilesResult = await FilePicker.platform.pickFiles(
        lockParentWindow: true,
        type: widget.acceptFileType.getFilePickerFileType(),
        withData: true,
      );

      if (pickFilesResult == null || pickFilesResult.files.isEmpty) {
        return;
      }

      final platformFile = pickFilesResult.files.first;
      final mimeType = lookupMimeType(platformFile.extension!);
      final file = XFile.fromData(
        platformFile.bytes!,
        name: platformFile.name,
        mimeType: mimeType,
        length: platformFile.size,
      );
      await onPickFile(file);
    } catch (e) {
      log(e.toString());

      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(widget.pickFileError),
            backgroundColor: theme.colorScheme.error,
          ),
        );
    }
  }

  bool isMimeTypeValid(XFile file) {
    if (widget.acceptFileType == AcceptFileType.any) return true;

    if (file.mimeType == null) return false;
    final mimeType = file.mimeType!;

    if (mimeType.startsWith('image/') &&
        (widget.acceptFileType == AcceptFileType.image || widget.acceptFileType == AcceptFileType.media))
      return true;
    if (mimeType.startsWith('audio/') &&
        (widget.acceptFileType == AcceptFileType.audio || widget.acceptFileType == AcceptFileType.media))
      return true;
    if (mimeType.startsWith('video/') &&
        (widget.acceptFileType == AcceptFileType.video || widget.acceptFileType == AcceptFileType.media))
      return true;

    return false;
  }

  Future<void> onPickFile(XFile file) async {
    widget.onPickedFile(file);
  }

  Widget buildDecoration({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        color: _isDragging ? widget.backgroundColor : widget.draggingColor,
        padding: const EdgeInsets.all(8),
        child: DottedBorder(
          borderType: BorderType.RRect,
          radius: const Radius.circular(16),
          color: widget.foregroundColor,
          strokeWidth: 3,
          dashPattern: const [8, 4],
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DropTarget(
      onDragDone: (detail) {
        if (detail.files.isEmpty) return;

        final file = detail.files.first;

        if (!isMimeTypeValid(file)) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(widget.fileTypeNotAcceptedError),
                backgroundColor: theme.colorScheme.error,
              ),
            );
          return;
        }

        onPickFile(file);
      },
      onDragEntered: (detail) {
        setState(() {
          _isDragging = true;
        });
      },
      onDragExited: (detail) {
        setState(() {
          _isDragging = false;
        });
      },
      child: buildDecoration(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cloud_upload,
                color: widget.foregroundColor,
                size: 88,
              ),
              Text(
                widget.dropFileHereText,
                style: widget.textStyle.copyWith(color: widget.foregroundColor),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 16),
                  backgroundColor: widget.foregroundColor.withOpacity(0.4),
                  shape: const RoundedRectangleBorder(),
                ),
                icon: Icon(
                  Icons.search,
                  size: 24,
                  color: widget.foregroundColor,
                ),
                label: Text(
                  widget.browseFiles,
                  style: widget.textStyle.copyWith(color: widget.foregroundColor),
                ),
                onPressed: pickFile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

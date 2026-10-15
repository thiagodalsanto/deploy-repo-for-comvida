// ignore_for_file: avoid_catches_without_on_clauses

import 'dart:developer';

import 'package:bable2_widgets/src/enums/enums.dart';
import 'package:cross_file/cross_file.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:mime/mime.dart';

class FormSingleFileUploadField extends StatefulWidget {
  const FormSingleFileUploadField({
    required this.name,
    required this.labelText,
    super.key,
    this.prefixIcon,
    this.initialFileName,
    this.validator,
    this.onClear,
    this.onSaved,
    this.acceptFileType = AcceptFileType.any,
    this.canRemoveFile = true,
    this.clearLabel = 'Clear',
    this.pickFileError = 'Could not pick selected file',
    this.fileTypeNotAcceptedError = 'File type not accepted',
    this.uploadFileHint = 'Drag a file here or click to browser',
    this.releaseFileHereHint = 'Release file here...',
  });

  final String name;
  final String labelText;
  final Widget? prefixIcon;
  final String? initialFileName;
  final FormFieldValidator<XFile>? validator;
  final VoidCallback? onClear;
  final ValueChanged<XFile?>? onSaved;
  final AcceptFileType acceptFileType;
  final bool canRemoveFile;
  final String clearLabel;
  final String pickFileError;
  final String fileTypeNotAcceptedError;
  final String uploadFileHint;
  final String releaseFileHereHint;

  @override
  State<FormSingleFileUploadField> createState() => _FormSingleFileUploadFieldState();
}

class _FormSingleFileUploadFieldState extends State<FormSingleFileUploadField> {
  bool _isDragging = false;
  int? _fileSize;
  bool _removeFile = false;

  Future<void> pickFile(
    BuildContext context,
    FormFieldState<XFile> field,
  ) async {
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
      onPickFile(field, file);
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

  void onPickFile(
    FormFieldState<XFile> field,
    XFile file,
  ) {
    _fileSize = null;
    calculateFileSize(file);

    field.didChange(file);
  }

  Future<void> calculateFileSize(XFile? file) async {
    if (file == null) return;

    final size = await file.length();
    setState(() {
      _fileSize = size;
    });
  }

  String buildFileLabel(XFile? file) {
    if (file == null) {
      if (widget.initialFileName != null && (widget.canRemoveFile == false || _removeFile == false)) {
        return widget.initialFileName!;
      }

      return widget.uploadFileHint;
    }

    var label = file.name;

    if (file.mimeType != null) {
      label += ' (${file.mimeType}';
    }

    if (_fileSize != null) {
      label += '; ${filesize(_fileSize)}';
    }

    if (label.length > file.name.length) {
      label += ')';
    }

    return label;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FormBuilderField<XFile>(
      name: widget.name,
      validator: widget.validator,
      onSaved: widget.onSaved,
      builder: (FormFieldState<XFile> field) {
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

            onPickFile(field, file);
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
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: widget.labelText,
              errorText: field.errorText,
              prefixIcon: widget.prefixIcon,
              suffixIcon: IconButton(
                onPressed: () {
                  field.didChange(null);
                  _removeFile = true;

                  widget.onClear?.call();
                },
                icon: const Icon(Icons.clear),
              ),
            ),
            child: _isDragging
                ? Text(widget.releaseFileHereHint)
                : InkWell(
                    onTap: () => pickFile(context, field),
                    child: Text(buildFileLabel(field.value)),
                  ),
          ),
        );
      },
    );
  }
}

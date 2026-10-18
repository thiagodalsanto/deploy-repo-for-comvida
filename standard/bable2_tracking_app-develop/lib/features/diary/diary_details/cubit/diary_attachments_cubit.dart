import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:cross_file/cross_file.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:mime/mime.dart';

part 'diary_attachments_state.dart';

class DiaryAttachmentsCubit extends Cubit<DiaryAttachmentsState> {
  DiaryAttachmentsCubit({
    required this.diaryEntryId,
    required this.bable2Repository,
  }) : super(DiaryAttachmentsInitial());

  final String diaryEntryId;
  final Bable2Repository bable2Repository;

  Future<void> addAttachments(FilePickerResult addAttachments) async {
    emit(DiaryAttachmentsLoading());

    try {
      final files = <XFile>[];
      for (final path in addAttachments.paths) {
        if (path == null) continue;

        final mimeType = lookupMimeType(path);
        files.add(XFile(path, mimeType: mimeType));
      }

      await bable2Repository.diaryEntries!
          .createDiaryEntryAttachment(diaryEntryId, files);

      emit(DiaryAttachmentsAdded());
    } catch (e) {
      log(e.toString());

      emit(DiaryAttachmentsError());
    }
  }

  Future<void> deleteAttachment(FileDocument attachment) async {
    emit(DiaryAttachmentsLoading());

    try {
      await bable2Repository.diaryEntries!
          .deleteDiaryEntryAttachment(diaryEntryId, attachment.id);

      emit(DiaryAttachmentsDeleted());
    } catch (e) {
      log(e.toString());

      emit(DiaryAttachmentsError());
    }
  }
}

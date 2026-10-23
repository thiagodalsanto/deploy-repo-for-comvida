import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';

part 'diary_attachments_state.dart';

/// Faz a gestão dos anexos de um registo do diário.
///
/// A opção de anexar ficheiros foi removida da aplicação — esta cubit
/// mantém apenas a remoção de anexos de registos que já os tinham.
class DiaryAttachmentsCubit extends Cubit<DiaryAttachmentsState> {
  DiaryAttachmentsCubit({
    required this.diaryEntryId,
    required this.bable2Repository,
  }) : super(DiaryAttachmentsInitial());

  final String diaryEntryId;
  final Bable2Repository bable2Repository;

  Future<void> deleteAttachment(FileDocument attachment) async {
    emit(DiaryAttachmentsLoading());

    try {
      await bable2Repository.diaryEntries!.deleteDiaryEntryAttachment(
        diaryEntryId,
        attachment.id,
      );

      emit(DiaryAttachmentsDeleted());
    } catch (e) {
      log(e.toString());

      emit(DiaryAttachmentsError());
    }
  }
}

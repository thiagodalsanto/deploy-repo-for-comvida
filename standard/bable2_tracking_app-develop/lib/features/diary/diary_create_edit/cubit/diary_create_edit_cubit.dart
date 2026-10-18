import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'diary_create_edit_state.dart';

class DiaryCreateEditCubit extends Cubit<DiaryCreateEditState> {
  DiaryCreateEditCubit({
    required this.bable2Repository,
  })  : diaryFields = DiaryFields(),
        super(DiaryCreateEditInitial());

  final Bable2Repository bable2Repository;
  final DiaryFields diaryFields;

  bool isNewEntry = true;
  DiaryEntry? _diaryEntry;

  Future<void> fetchData(String? diaryEntryId) async {
    emit(const DiaryCreateEditLoading());

    if (diaryEntryId != null) {
      isNewEntry = false;

      try {
        _diaryEntry =
            await bable2Repository.diaryEntries!.getDiaryEntry(diaryEntryId);
      } catch (e) {
        log(e.toString());

        return emit(const DiaryCreateEditError());
      }
    } else {
      _diaryEntry = null;
    }

    emit(
      DiaryCreateEditReady(
        isNewEntry: isNewEntry,
        diaryEntry: _diaryEntry,
      ),
    );
  }

  Future<void> submitForm() async {
    emit(const DiaryCreateEditSubmitting());

    if (diaryFields.extraFields == null) {
      log('Extra fields field is null');

      return emit(const DiaryCreateEditError());
    }

    try {
      if (isNewEntry) {
        final createDiaryEntry =
            CreateDiaryEntry(diaryFields.notes, diaryFields.extraFields!);
        _diaryEntry = await bable2Repository.diaryEntries!
            .createDiaryEntry(createDiaryEntry);
      } else {
        final updateDiaryEntry =
            UpdateDiaryEntry(diaryFields.notes, diaryFields.extraFields!);
        _diaryEntry = await bable2Repository.diaryEntries!
            .updateDiaryEntry(_diaryEntry!.id, updateDiaryEntry);
      }

      emit(
        DiaryCreateEditSuccess(
          isNewEntry: isNewEntry,
          diaryEntry: _diaryEntry,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(const DiaryCreateEditError());
    }
  }
}

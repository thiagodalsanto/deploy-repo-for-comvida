import 'dart:developer';

import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'diary_actions_state.dart';

class DiaryActionsCubit extends Cubit<DiaryActionsState> {
  DiaryActionsCubit({
    required this.bable2Repository,
  }) : super(DiaryActionsInitial());

  final Bable2Repository bable2Repository;

  Future<void> deleteEntry(String diaryEntryId) async {
    emit(DiaryActionsLoading());

    try {
      await bable2Repository.diaryEntries!.deleteDiaryEntry(diaryEntryId);
    } catch (e) {
      log(e.toString());

      return emit(DiaryActionsError());
    }

    emit(DiaryActionsDeleteSuccess());
  }
}

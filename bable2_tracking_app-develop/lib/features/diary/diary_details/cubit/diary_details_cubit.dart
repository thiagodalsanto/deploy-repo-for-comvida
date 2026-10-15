import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'diary_details_state.dart';

class DiaryDetailsCubit extends Cubit<DiaryDetailsState> {
  DiaryDetailsCubit({
    required this.bable2Repository,
  }) : super(DiaryDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String diaryEntryId) async {
    emit(DiaryDetailsLoading());

    try {
      final data =
          await bable2Repository.diaryEntries!.getDiaryEntry(diaryEntryId);

      emit(DiaryDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(DiaryDetailsError());
    }
  }
}

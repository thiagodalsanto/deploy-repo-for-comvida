import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/diary/diary_list/models/diary_list_filter_fields.dart';
import 'package:bable2_tracking_app/mock_ups/diary_mock_data.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'diary_list_event.dart';
part 'diary_list_state.dart';

class DiaryListBloc extends Bloc<DiaryListEvent, DiaryListState> {
  DiaryListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
    this.useMockData = false,
  }) : _offset = 0,
       filters = DiaryListFilterFields(),
       super(DiaryListInitial()) {
    on<DiaryListFetchEvent>((event, emit) async {
      emit(DiaryListLoading());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: sequential());

    on<DiaryListFetchMoreEvent>((event, emit) async {
      emit(DiaryListLoadingMore());

      await _fetchData(emit, expandLimit);
    }, transformer: blocDebounce(const Duration(milliseconds: 50)));

    on<DiaryListRefreshEvent>((event, emit) async {
      emit(DiaryListRefreshing());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: droppable());
  }

  final Bable2Repository bable2Repository;
  final int fetchLimit;
  final int expandLimit;
  final bool useMockData;
  final DiaryListFilterFields filters;

  int _offset;

  void clearFilters() {
    filters
      ..category = null
      ..interval = null
      ..startDate = null
      ..endDate = null;
  }

  Future<void> _fetchData(Emitter<DiaryListState> emit, int limit) async {
    try {
      if (useMockData) {
        emit(DiaryListLoaded(data: diaryListMockData));
        _offset += diaryListMockData.length;
        return;
      }

      final pagination = await bable2Repository.diaryEntries!.getDiaryEntries(
        ListDiaryEntriesOptions(
          limit: limit,
          offset: _offset,
          category: filters.category,
          startDate: filters.startDate,
          endDate: filters.endDate,
        ),
      );

      emit(DiaryListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(DiaryListError());
    }
  }
}

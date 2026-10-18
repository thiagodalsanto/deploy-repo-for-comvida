import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/models/models.dart';
import 'package:bable2_tracking_app/mock_ups/reminders_mock_data.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'reminders_list_event.dart';
part 'reminders_list_state.dart';

class RemindersListBloc extends Bloc<RemindersListEvent, RemindersListState> {
  RemindersListBloc({
    required this.bable2Repository,
    this.fetchLimit = 5,
    this.expandLimit = 2,
    this.useMockData = false,
  }) : _offset = 0,
       filters = RemindersListFilterFields(),
       super(RemindersListInitial()) {
    on<RemindersListFetchEvent>((event, emit) async {
      emit(RemindersListLoading());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: sequential());

    on<RemindersListFetchMoreEvent>((event, emit) async {
      emit(RemindersListLoadingMore());

      await _fetchData(emit, expandLimit);
    }, transformer: blocDebounce(const Duration(milliseconds: 50)));

    on<RemindersListRefreshEvent>((event, emit) async {
      emit(RemindersListRefreshing());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: droppable());
  }

  final Bable2Repository bable2Repository;
  final int fetchLimit;
  final int expandLimit;
  final bool useMockData;
  final RemindersListFilterFields filters;

  int _offset;

  void clearFilters() {
    filters.category = null;
  }

  Future<void> _fetchData(Emitter<RemindersListState> emit, int limit) async {
    try {
      if (useMockData) {
        emit(RemindersListLoaded(data: remindersListMockData));
        _offset += remindersListMockData.length;
        return;
      }

      final pagination = await bable2Repository.reminders!.getReminders(
        ListRemindersOptions(limit: limit, offset: _offset, category: filters.category),
      );

      emit(RemindersListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(RemindersListError());
    }
  }
}

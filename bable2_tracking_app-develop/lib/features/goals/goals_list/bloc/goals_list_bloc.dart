import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/models/goals_list_filter_fields.dart';
import 'package:bable2_tracking_app/mock_ups/goals_mock_data.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_list_event.dart';
part 'goals_list_state.dart';

class GoalsListBloc extends Bloc<GoalsListEvent, GoalsListState> {
  GoalsListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
    this.useMockData = false,
    this.initialOnlyAchieved,
  }) : _offset = 0,
       filters = GoalsListFilterFields()..onlyAchieved = initialOnlyAchieved,
       super(GoalsListInitial()) {
    on<GoalsListFetchEvent>((event, emit) async {
      emit(GoalsListLoading());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: sequential());

    on<GoalsListFetchMoreEvent>((event, emit) async {
      emit(GoalsListLoadingMore());

      await _fetchData(emit, expandLimit);
    }, transformer: blocDebounce(const Duration(milliseconds: 50)));

    on<GoalsListRefreshEvent>((event, emit) async {
      emit(GoalsListRefreshing());

      _offset = 0;

      await _fetchData(emit, fetchLimit);
    }, transformer: droppable());
  }

  final Bable2Repository bable2Repository;
  final int fetchLimit;
  final int expandLimit;
  final bool useMockData;

  /// Filtro inicial (ex.: abrir já filtrando pelas metas ativas).
  final bool? initialOnlyAchieved;
  final GoalsListFilterFields filters;

  int _offset;

  void clearFilters() {
    filters
      ..onlyAchieved = null
      ..interval = null
      ..startDate = null
      ..endDate = null;
  }

  Future<void> _fetchData(Emitter<GoalsListState> emit, int limit) async {
    try {
      if (useMockData) {
        emit(GoalsListLoaded(data: goalsListMockData));
        _offset += goalsListMockData.length;
        return;
      }

      final pagination = await bable2Repository.goals!.getGoals(
        ListGoalsOptions(
          limit: limit,
          offset: _offset,
          onlyAchieved: filters.onlyAchieved,
          startDate: filters.startDate,
          endDate: filters.endDate,
        ),
      );

      emit(GoalsListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(GoalsListError());
    }
  }
}

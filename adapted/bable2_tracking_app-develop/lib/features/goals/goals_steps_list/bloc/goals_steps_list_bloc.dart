import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_steps_list_event.dart';
part 'goals_steps_list_state.dart';

class GoalsStepsListBloc
    extends Bloc<GoalsStepsListEvent, GoalsStepsListState> {
  GoalsStepsListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
  })  : _offset = 0,
        super(GoalsStepsListInitial()) {
    on<GoalsStepsListFetchEvent>(
      (event, emit) async {
        emit(GoalsStepsListLoading());

        _offset = 0;

        await _fetchData(emit, event.goalId, fetchLimit);
      },
      transformer: droppable(),
    );

    on<GoalsStepsListFetchMoreEvent>(
      (event, emit) async {
        emit(GoalsStepsListLoadingMore());

        await _fetchData(emit, event.goalId, expandLimit);
      },
      transformer: blocDebounce(const Duration(milliseconds: 50)),
    );

    on<GoalsStepsListRefreshEvent>(
      (event, emit) async {
        emit(GoalsStepsListRefreshing());

        _offset = 0;

        await _fetchData(emit, event.goalId, fetchLimit);
      },
      transformer: droppable(),
    );
  }

  final Bable2Repository bable2Repository;
  final int fetchLimit;
  final int expandLimit;

  int _offset;

  Future<void> _fetchData(
    Emitter<GoalsStepsListState> emit,
    String goalId,
    int limit,
  ) async {
    try {
      final pagination = await bable2Repository.goals!.getGoalSteps(
        goalId,
        ListGoalStepsOptions(
          limit: limit,
          offset: _offset,
        ),
      );

      emit(GoalsStepsListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(GoalsStepsListError());
    }
  }
}

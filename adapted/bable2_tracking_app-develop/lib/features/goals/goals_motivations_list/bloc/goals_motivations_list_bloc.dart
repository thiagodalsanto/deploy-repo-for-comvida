import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_motivations_list_event.dart';
part 'goals_motivations_list_state.dart';

class GoalsMotivationsListBloc
    extends Bloc<GoalsMotivationsListEvent, GoalsMotivationsListState> {
  GoalsMotivationsListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
  })  : _offset = 0,
        super(GoalsMotivationsListInitial()) {
    on<GoalsMotivationsListFetchEvent>(
      (event, emit) async {
        emit(GoalsMotivationsListLoading());

        _offset = 0;

        await _fetchData(emit, event.goalId, fetchLimit);
      },
      transformer: droppable(),
    );

    on<GoalsMotivationsListFetchMoreEvent>(
      (event, emit) async {
        emit(GoalsMotivationsListLoadingMore());

        await _fetchData(emit, event.goalId, expandLimit);
      },
      transformer: blocDebounce(const Duration(milliseconds: 50)),
    );

    on<GoalsMotivationsListRefreshEvent>(
      (event, emit) async {
        emit(GoalsMotivationsListRefreshing());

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
    Emitter<GoalsMotivationsListState> emit,
    String goalId,
    int limit,
  ) async {
    try {
      final pagination = await bable2Repository.goals!.getGoalMotivations(
        goalId,
        ListGoalMotivationsOptions(
          limit: limit,
          offset: _offset,
        ),
      );

      emit(GoalsMotivationsListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(GoalsMotivationsListError());
    }
  }
}

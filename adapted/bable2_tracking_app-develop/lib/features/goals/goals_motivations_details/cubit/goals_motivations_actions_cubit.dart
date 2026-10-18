import 'dart:developer';

import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_motivations_actions_state.dart';

class GoalsMotivationsActionsCubit extends Cubit<GoalsMotivationsActionsState> {
  GoalsMotivationsActionsCubit({
    required this.bable2Repository,
    required this.goalId,
  }) : super(GoalsMotivationsActionsInitial());

  final Bable2Repository bable2Repository;
  final String goalId;

  Future<void> deleteMotivation(String motivationId) async {
    emit(GoalsMotivationsActionsLoading());

    try {
      await bable2Repository.goals!.deleteGoalMotivation(goalId, motivationId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsMotivationsActionsError());
    }

    emit(GoalsMotivationsActionsDeleteSuccess());
  }
}

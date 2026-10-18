import 'dart:developer';

import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_actions_state.dart';

class GoalsActionsCubit extends Cubit<GoalsActionsState> {
  GoalsActionsCubit({
    required this.bable2Repository,
  }) : super(GoalsActionsInitial());

  final Bable2Repository bable2Repository;

  Future<void> deleteGoal(String goalId) async {
    emit(GoalsActionsLoading());

    try {
      await bable2Repository.goals!.deleteGoal(goalId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsActionsError());
    }

    emit(GoalsActionsDeleteSuccess());
  }

  Future<void> nextStep(String goalId) async {
    emit(GoalsActionsLoading());

    try {
      await bable2Repository.goals!.updateGoalNextStep(goalId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsActionsError());
    }

    emit(GoalsActionsNextStepSuccess());
  }
}

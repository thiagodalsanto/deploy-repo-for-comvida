import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_steps_actions_state.dart';

class GoalsStepsActionsCubit extends Cubit<GoalsStepsActionsState> {
  GoalsStepsActionsCubit({
    required this.bable2Repository,
    required this.goalId,
  }) : super(GoalsStepsActionsInitial());

  final Bable2Repository bable2Repository;
  final String goalId;

  Future<void> deleteStep(String stepId) async {
    emit(GoalsStepsActionsLoading());

    try {
      await bable2Repository.goals!.deleteGoalStep(goalId, stepId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsStepsActionsError());
    }

    emit(GoalsStepsActionsDeleteSuccess());
  }

  Future<void> createDiaryEntry(
    String stepId,
    String notes,
  ) async {
    emit(GoalsStepsActionsLoading());

    try {
      final goalStepDiaryEntry = CreateGoalStepDiaryEntry(
        notes: notes,
      );
      await bable2Repository.goals!
          .createGoalStepDiaryEntry(goalId, stepId, goalStepDiaryEntry);
    } catch (e) {
      log(e.toString());

      return emit(GoalsStepsActionsError());
    }

    emit(GoalsStepsActionsCreateDiaryEntrySuccess());
  }

  Future<void> stepUp(String stepId) async {
    emit(GoalsStepsActionsLoading());

    try {
      await bable2Repository.goals!.updateGoalStepUp(goalId, stepId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsStepsActionsError());
    }

    emit(GoalsStepsActionsStepUpSuccess());
  }

  Future<void> stepDown(String stepId) async {
    emit(GoalsStepsActionsLoading());

    try {
      await bable2Repository.goals!.updateGoalStepDown(goalId, stepId);
    } catch (e) {
      log(e.toString());

      return emit(GoalsStepsActionsError());
    }

    emit(GoalsStepsActionsStepDownSuccess());
  }
}

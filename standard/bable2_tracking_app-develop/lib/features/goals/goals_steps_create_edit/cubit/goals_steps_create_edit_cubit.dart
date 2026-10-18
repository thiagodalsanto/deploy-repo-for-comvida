import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_create_edit/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'goals_steps_create_edit_state.dart';

class GoalsStepsCreateEditCubit extends Cubit<GoalsStepsCreateEditState> {
  GoalsStepsCreateEditCubit({
    required this.bable2Repository,
    required this.goalId,
  })  : goalStepFields = GoalStepFields(),
        super(GoalsStepsCreateEditInitial());

  final Bable2Repository bable2Repository;
  final String goalId;
  final GoalStepFields goalStepFields;

  bool isNewEntry = true;
  GoalStep? _goalStep;

  Future<void> fetchData(String? stepId) async {
    emit(const GoalsStepsCreateEditLoading());

    if (stepId != null) {
      isNewEntry = false;

      try {
        _goalStep = await bable2Repository.goals!.getGoalStep(goalId, stepId);
      } catch (e) {
        log(e.toString());

        return emit(const GoalsStepsCreateEditError());
      }
    } else {
      _goalStep = null;
    }

    emit(
      GoalsStepsCreateEditReady(
        isNewEntry: isNewEntry,
        goalStep: _goalStep,
      ),
    );
  }

  Future<void> submitForm() async {
    emit(const GoalsStepsCreateEditSubmitting());

    try {
      if (isNewEntry) {
        final createGoalStep =
            CreateGoalStep(description: goalStepFields.description!);
        _goalStep = await bable2Repository.goals!
            .createGoalStep(goalId, createGoalStep);
      } else {
        final updateGoalStep =
            UpdateGoalStep(description: goalStepFields.description!);
        _goalStep = await bable2Repository.goals!
            .updateGoalStep(goalId, _goalStep!.id, updateGoalStep);
      }

      emit(
        GoalsStepsCreateEditSuccess(
          isNewEntry: isNewEntry,
          goalStep: _goalStep,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(const GoalsStepsCreateEditError());
    }
  }
}

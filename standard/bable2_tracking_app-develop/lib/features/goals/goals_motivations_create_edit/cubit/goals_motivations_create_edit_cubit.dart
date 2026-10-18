import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_create_edit/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'goals_motivations_create_edit_state.dart';

class GoalsMotivationsCreateEditCubit
    extends Cubit<GoalsMotivationsCreateEditState> {
  GoalsMotivationsCreateEditCubit({
    required this.bable2Repository,
    required this.goalId,
  })  : goalMotivationFields = GoalMotivationFields(),
        super(GoalsMotivationsCreateEditInitial());

  final Bable2Repository bable2Repository;
  final String goalId;
  final GoalMotivationFields goalMotivationFields;

  bool isNewEntry = true;
  GoalMotivation? _goalMotivation;

  Future<void> fetchData(String? motivationId) async {
    emit(const GoalsMotivationsCreateEditLoading());

    if (motivationId != null) {
      isNewEntry = false;

      try {
        _goalMotivation = await bable2Repository.goals!
            .getGoalMotivation(goalId, motivationId);
      } catch (e) {
        log(e.toString());

        return emit(const GoalsMotivationsCreateEditError());
      }
    } else {
      _goalMotivation = null;
    }

    emit(
      GoalsMotivationsCreateEditReady(
        isNewEntry: isNewEntry,
        goalMotivation: _goalMotivation,
      ),
    );
  }

  Future<void> submitForm() async {
    emit(const GoalsMotivationsCreateEditSubmitting());

    try {
      if (isNewEntry) {
        final createGoalMotivation = CreateGoalMotivation(
          description: goalMotivationFields.description!,
        );
        _goalMotivation = await bable2Repository.goals!
            .createGoalMotivation(goalId, createGoalMotivation);
      } else {
        final updateGoalMotivation = UpdateGoalMotivation(
          description: goalMotivationFields.description!,
        );
        _goalMotivation = await bable2Repository.goals!.updateGoalMotivation(
          goalId,
          _goalMotivation!.id,
          updateGoalMotivation,
        );
      }

      emit(
        GoalsMotivationsCreateEditSuccess(
          isNewEntry: isNewEntry,
          goalMotivation: _goalMotivation,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(const GoalsMotivationsCreateEditError());
    }
  }
}

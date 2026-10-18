import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_create_edit/models/goal_fields.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'goals_create_edit_state.dart';

class GoalsCreateEditCubit extends Cubit<GoalsCreateEditState> {
  GoalsCreateEditCubit({
    required this.bable2Repository,
  })  : goalFields = GoalFields(),
        super(GoalsCreateEditInitial());

  final Bable2Repository bable2Repository;
  final GoalFields goalFields;

  bool isNewEntry = true;
  Goal? _goal;

  Future<void> fetchData(String? goalId) async {
    emit(const GoalsCreateEditLoading());

    if (goalId != null) {
      isNewEntry = false;

      try {
        _goal = await bable2Repository.goals!.getGoal(goalId);
      } catch (e) {
        log(e.toString());

        return emit(const GoalsCreateEditError());
      }
    } else {
      _goal = null;
    }

    emit(
      GoalsCreateEditReady(
        isNewEntry: isNewEntry,
        goal: _goal,
      ),
    );
  }

  Future<void> submitForm() async {
    emit(const GoalsCreateEditSubmitting());

    try {
      if (isNewEntry) {
        final createGoal = CreateGoal(goal: goalFields.goal!);
        _goal = await bable2Repository.goals!.createGoal(createGoal);
      } else {
        final updateGoal = UpdateGoal(goal: goalFields.goal!);
        _goal = await bable2Repository.goals!.updateGoal(_goal!.id, updateGoal);
      }

      emit(
        GoalsCreateEditSuccess(
          isNewEntry: isNewEntry,
          goal: _goal,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(const GoalsCreateEditError());
    }
  }
}

import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_steps_details_state.dart';

class GoalsStepsDetailsCubit extends Cubit<GoalsStepsDetailsState> {
  GoalsStepsDetailsCubit({
    required this.bable2Repository,
  }) : super(GoalsStepsDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String goalId, String stepId) async {
    emit(GoalsStepsDetailsLoading());

    try {
      final data = await bable2Repository.goals!.getGoalStep(goalId, stepId);

      emit(GoalsStepsDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(GoalsStepsDetailsError());
    }
  }
}

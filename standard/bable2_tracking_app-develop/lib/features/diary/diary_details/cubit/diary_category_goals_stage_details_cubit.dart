import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'diary_category_goals_stage_details_state.dart';

class DiaryCategoryGoalsStageDetailsCubit
    extends Cubit<DiaryCategoryGoalsStageDetailsState> {
  DiaryCategoryGoalsStageDetailsCubit({
    required this.bable2Repository,
  }) : super(DiaryCategoryGoalsStageDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String goalId, String goalStepId) async {
    emit(DiaryCategoryGoalsStageDetailsLoading());

    try {
      final goalData = await bable2Repository.goals!.getGoal(goalId);
      final goalStepData =
          await bable2Repository.goals!.getGoalStep(goalId, goalStepId);

      emit(
        DiaryCategoryGoalsStageDetailsLoaded(
          goalData: goalData,
          goalStepData: goalStepData,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(DiaryCategoryGoalsStageDetailsError());
    }
  }
}

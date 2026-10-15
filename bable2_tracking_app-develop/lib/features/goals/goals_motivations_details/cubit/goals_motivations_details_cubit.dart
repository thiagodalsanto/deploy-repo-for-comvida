import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_motivations_details_state.dart';

class GoalsMotivationsDetailsCubit extends Cubit<GoalsMotivationsDetailsState> {
  GoalsMotivationsDetailsCubit({
    required this.bable2Repository,
  }) : super(GoalsMotivationsDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String goalId, String motivationId) async {
    emit(GoalsMotivationsDetailsLoading());

    try {
      final data =
          await bable2Repository.goals!.getGoalMotivation(goalId, motivationId);

      emit(GoalsMotivationsDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(GoalsMotivationsDetailsError());
    }
  }
}

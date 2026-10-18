import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'goals_details_state.dart';

class GoalsDetailsCubit extends Cubit<GoalsDetailsState> {
  GoalsDetailsCubit({
    required this.bable2Repository,
  }) : super(GoalsDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String goalId) async {
    emit(GoalsDetailsLoading());

    try {
      final data = await bable2Repository.goals!.getGoal(goalId);

      emit(GoalsDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(GoalsDetailsError());
    }
  }
}

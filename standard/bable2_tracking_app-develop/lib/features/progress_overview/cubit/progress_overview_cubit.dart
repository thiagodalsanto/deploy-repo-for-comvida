import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'progress_overview_state.dart';

class ProgressOverviewCubit extends Cubit<ProgressOverviewState> {
  ProgressOverviewCubit({required this.bable2Repository}) : super(ProgressOverviewInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData() async {
    emit(ProgressOverviewLoading());

    try {
      final progressOverviewRepository = bable2Repository.progressOverview;
      if (progressOverviewRepository == null) {
        throw StateError('Progress overview API is not configured');
      }

      final progressOverview = await progressOverviewRepository.getOverview();

      emit(ProgressOverviewLoaded(data: progressOverview));
    } catch (e) {
      log(e.toString());

      emit(ProgressOverviewError());
    }
  }
}

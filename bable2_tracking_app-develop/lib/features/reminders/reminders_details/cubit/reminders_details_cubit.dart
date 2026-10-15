import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'reminders_details_state.dart';

class RemindersDetailsCubit extends Cubit<RemindersDetailsState> {
  RemindersDetailsCubit({
    required this.bable2Repository,
  }) : super(RemindersDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String reminderId) async {
    emit(RemindersDetailsLoading());

    try {
      final data = await bable2Repository.reminders!.getReminder(reminderId);

      emit(RemindersDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(RemindersDetailsError());
    }
  }
}

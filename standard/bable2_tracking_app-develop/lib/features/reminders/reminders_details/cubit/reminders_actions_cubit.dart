import 'dart:developer';

import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'reminders_actions_state.dart';

class RemindersActionsCubit extends Cubit<RemindersActionsState> {
  RemindersActionsCubit({
    required this.bable2Repository,
  }) : super(RemindersActionsInitial());

  final Bable2Repository bable2Repository;

  Future<void> deleteEntry(String reminderId) async {
    emit(RemindersActionsLoading());

    try {
      await bable2Repository.reminders!.deleteReminder(reminderId);
    } catch (e) {
      log(e.toString());

      return emit(RemindersActionsError());
    }

    emit(RemindersActionsDeleteSuccess());
  }
}

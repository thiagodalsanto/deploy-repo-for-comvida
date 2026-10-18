import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'reminders_create_edit_state.dart';

class RemindersCreateEditCubit extends Cubit<RemindersCreateEditState> {
  RemindersCreateEditCubit({
    required this.bable2Repository,
  }) : super(RemindersCreateEditInitial());

  final Bable2Repository bable2Repository;

  bool isNewEntry = true;
  Reminder? _reminder;
  Set<ReminderWeekday> weekdays = {};
  Set<int> time = {};
  CreateUpdateReminderExtraFields? reminderExtraFields;

  Future<void> fetchData(String? reminderId) async {
    emit(const RemindersCreateEditLoading());

    if (reminderId != null) {
      isNewEntry = false;

      try {
        _reminder = await bable2Repository.reminders!.getReminder(reminderId);
      } catch (e) {
        log(e.toString());

        return emit(const RemindersCreateEditError());
      }
    } else {
      _reminder = null;
    }

    emit(
      RemindersCreateEditReady(
        isNewEntry: isNewEntry,
        reminder: _reminder,
      ),
    );
  }

  Future<void> submitForm() async {
    emit(const RemindersCreateEditSubmitting());

    if (reminderExtraFields == null) {
      log('Extra fields field is null');

      return emit(const RemindersCreateEditError());
    }

    try {
      if (isNewEntry) {
        final createReminder = CreateReminder(
          weekdays: weekdays,
          time: time,
          extraFields: reminderExtraFields!,
        );
        _reminder =
            await bable2Repository.reminders!.createReminder(createReminder);
      } else {
        final updateReminder = UpdateReminder(
          weekdays: weekdays,
          time: time,
          extraFields: reminderExtraFields!,
        );
        _reminder = await bable2Repository.reminders!
            .updateReminder(_reminder!.id, updateReminder);
      }

      emit(
        RemindersCreateEditSuccess(
          isNewEntry: isNewEntry,
          reminder: _reminder,
        ),
      );
    } catch (e) {
      log(e.toString());

      emit(const RemindersCreateEditError());
    }
  }
}

import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart' hide Reminder;
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/reminders/utils/utils.dart';
import 'package:bable2_tracking_app/l10n/arb/app_localizations.dart';
import 'package:bable2_tracking_app/theme/color_schemes/color_schemes.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'reminders_events_calendar_event.dart';
part 'reminders_events_calendar_state.dart';

// TODO Optimize this feature with cache, etc.
class RemindersEventsCalendarBloc
    extends Bloc<RemindersEventsCalendarEvent, RemindersEventsCalendarState> {
  RemindersEventsCalendarBloc({required this.bable2Repository})
    : deviceCalendar = DeviceCalendarPlugin(),
      super(RemindersEventsCalendarInitial()) {
    on<RemindersEventsCalendarSyncEvent>(
      (event, emit) async => _syncCalendar(event.l10n, emit),
      transformer: droppable(),
    );
  }

  final DeviceCalendarPlugin deviceCalendar;
  final Bable2Repository bable2Repository;

  String? _calendarId;
  bool _partiallyFailedSync = false;

  Future<bool> _checkPermissions() async {
    final hasPermissionsResult = await deviceCalendar.hasPermissions();
    if (hasPermissionsResult.isSuccess == true &&
        (hasPermissionsResult.data ?? false)) {
      return true;
    }

    final requestPermissionsResult = await deviceCalendar.requestPermissions();
    if (requestPermissionsResult.isSuccess == false) return false;

    return requestPermissionsResult.data ?? false;
  }

  Future<Calendar?> _retrieveAppCalendar() async {
    final packageInfo = await PackageInfo.fromPlatform();

    final calendars = await deviceCalendar.retrieveCalendars();
    if (calendars.isSuccess == false ||
        calendars.data == null ||
        calendars.data!.isEmpty) {
      return null;
    }

    return calendars.data!.cast<Calendar?>().firstWhere(
      (element) => element?.name == packageInfo.appName,
      orElse: () => null,
    );
  }

  Future<String?> _createAppCalendar() async {
    final packageInfo = await PackageInfo.fromPlatform();

    final calendarResult = await deviceCalendar.createCalendar(
      packageInfo.appName,
      calendarColor: UIMainColorScheme.light.primary,
    );

    return calendarResult.data;
  }

  Future<bool> _deleteAppCalendar(String calendarId) async {
    final result = await deviceCalendar.deleteCalendar(calendarId);
    if (result.isSuccess == false) return false;

    return result.data ?? false;
  }

  Future<String?> _initCalendar() async {
    final foundCalendar = await _retrieveAppCalendar();

    // Delete calendar if it exists
    if (foundCalendar != null && foundCalendar.id != null) {
      final deleteSuccess = await _deleteAppCalendar(foundCalendar.id!);

      if (deleteSuccess == false) {
        return null;
      }
    }

    // Create new calendar
    return _createAppCalendar();
  }

  Future<bool> _createCalendarEvent(
    String title,
    TZDateTime dateTime,
    Set<ReminderWeekday> weekdays,
  ) async {
    final calendarEvent = Event(
      _calendarId,
      title: title,
      start: dateTime,
      end: dateTime.add(const Duration(minutes: 30)),
      availability: Availability.Free,
      recurrenceRule: RecurrenceRule(
        RecurrenceFrequency.Weekly,
        daysOfWeek: [
          if (weekdays.contains(ReminderWeekday.monday)) DayOfWeek.Monday,
          if (weekdays.contains(ReminderWeekday.tuesday)) DayOfWeek.Tuesday,
          if (weekdays.contains(ReminderWeekday.wednesday)) DayOfWeek.Wednesday,
          if (weekdays.contains(ReminderWeekday.thursday)) DayOfWeek.Thursday,
          if (weekdays.contains(ReminderWeekday.friday)) DayOfWeek.Friday,
          if (weekdays.contains(ReminderWeekday.saturday)) DayOfWeek.Saturday,
          if (weekdays.contains(ReminderWeekday.sunday)) DayOfWeek.Sunday,
        ],
      ),
      reminders: [
        Reminder(minutes: 5),
        Reminder(minutes: 15),
        Reminder(minutes: 30),
      ],
    );

    final result = await deviceCalendar.createOrUpdateEvent(calendarEvent);

    if (result == null || result.isSuccess == false) return false;
    return result.data != null;
  }

  TZDateTime _calculateStartDate(Set<ReminderWeekday> weekdays) {
    final now = DateTime.now();
    final today = TZDateTime.utc(now.year, now.month, now.day);

    var addDays = 0;
    var weekday = today.weekday;
    while (true) {
      if (weekday == DateTime.monday &&
          weekdays.contains(ReminderWeekday.monday)) {
        break;
      } else if (weekday == DateTime.tuesday &&
          weekdays.contains(ReminderWeekday.tuesday)) {
        break;
      } else if (weekday == DateTime.wednesday &&
          weekdays.contains(ReminderWeekday.wednesday)) {
        break;
      } else if (weekday == DateTime.thursday &&
          weekdays.contains(ReminderWeekday.thursday)) {
        break;
      } else if (weekday == DateTime.friday &&
          weekdays.contains(ReminderWeekday.friday)) {
        break;
      } else if (weekday == DateTime.saturday &&
          weekdays.contains(ReminderWeekday.saturday)) {
        break;
      } else if (weekday == DateTime.sunday &&
          weekdays.contains(ReminderWeekday.sunday)) {
        break;
      }

      addDays++;
      if (++weekday > DateTime.daysPerWeek) {
        weekday = DateTime.monday;
      }
    }

    return today.add(Duration(days: addDays));
  }

  Future<void> _createReminderEvent(
    AppLocalizations l10n,
    ReminderEvent reminderEvent,
  ) async {
    final categoryText = reminderCategoryToString(l10n, reminderEvent.category);

    final startDate = _calculateStartDate(reminderEvent.weekdays);

    for (final time in reminderEvent.time) {
      final dateTime = startDate.add(Duration(seconds: time));

      final result = await _createCalendarEvent(
        categoryText,
        dateTime,
        reminderEvent.weekdays,
      );
      if (result == false) {
        _partiallyFailedSync = true;
      }
    }
  }

  Future<void> _syncCalendar(
    AppLocalizations l10n,
    Emitter<RemindersEventsCalendarState> emit,
  ) async {
    // A web não tem calendário nativo (o device_calendar não tem
    // implementação para web): pula a sincronização — e o pedido de
    // permissão — por completo, sem emitir erro.
    if (kIsWeb) {
      return;
    }

    try {
      _partiallyFailedSync = false;

      final hasPermissions = await _checkPermissions();
      if (hasPermissions == false) {
        emit(RemindersEventsCalendarNoPermissions());
        return;
      }

      _calendarId = await _initCalendar();
      if (_calendarId == null) {
        emit(RemindersEventsCalendarSyncFailed());
        return;
      }

      final remindersEvents = await bable2Repository.reminders!
          .getRemindersEvents();

      final createRemindersEventsFutures = <Future<void>>[];
      for (final event in remindersEvents) {
        createRemindersEventsFutures.add(_createReminderEvent(l10n, event));
      }
      await Future.wait(createRemindersEventsFutures);

      if (_partiallyFailedSync == true) {
        emit(RemindersEventsCalendarSyncPartiallyFailed());
      } else {
        emit(RemindersEventsCalendarSyncSuccess());
      }
    } catch (e) {
      log(e.toString());

      emit(RemindersEventsCalendarSyncFailed());
    }
  }
}

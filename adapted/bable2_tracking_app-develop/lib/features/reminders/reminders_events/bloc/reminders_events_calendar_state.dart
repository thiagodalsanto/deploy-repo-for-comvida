part of 'reminders_events_calendar_bloc.dart';

@immutable
class RemindersEventsCalendarState extends Equatable {
  const RemindersEventsCalendarState();

  @override
  List<Object> get props => [];
}

@immutable
class RemindersEventsCalendarInitial extends RemindersEventsCalendarState {}

@immutable
class RemindersEventsCalendarSyncing extends RemindersEventsCalendarState {}

@immutable
class RemindersEventsCalendarSyncSuccess extends RemindersEventsCalendarState {}

@immutable
class RemindersEventsCalendarNoPermissions
    extends RemindersEventsCalendarState {}

@immutable
class RemindersEventsCalendarSyncPartiallyFailed
    extends RemindersEventsCalendarState {}

@immutable
class RemindersEventsCalendarSyncFailed extends RemindersEventsCalendarState {}

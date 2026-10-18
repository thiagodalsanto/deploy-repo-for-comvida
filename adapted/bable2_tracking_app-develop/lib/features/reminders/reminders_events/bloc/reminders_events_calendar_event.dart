part of 'reminders_events_calendar_bloc.dart';

@immutable
abstract class RemindersEventsCalendarEvent extends Equatable {
  const RemindersEventsCalendarEvent();

  @override
  List<Object> get props => [];
}

@immutable
class RemindersEventsCalendarSyncEvent extends RemindersEventsCalendarEvent {
  const RemindersEventsCalendarSyncEvent({
    required this.l10n,
  });

  final AppLocalizations l10n;

  @override
  List<Object> get props => [l10n];
}

part of 'reminders_create_edit_cubit.dart';

@immutable
abstract class RemindersCreateEditState extends Equatable {
  const RemindersCreateEditState({
    this.isNewEntry = true,
    this.reminder,
  });

  final bool isNewEntry;
  final Reminder? reminder;

  @override
  List<Object?> get props => [isNewEntry, reminder];
}

@immutable
class RemindersCreateEditInitial extends RemindersCreateEditState {}

@immutable
class RemindersCreateEditLoading extends RemindersCreateEditState {
  const RemindersCreateEditLoading({
    super.isNewEntry,
    super.reminder,
  });
}

@immutable
class RemindersCreateEditReady extends RemindersCreateEditState {
  const RemindersCreateEditReady({
    super.isNewEntry,
    super.reminder,
  });
}

@immutable
class RemindersCreateEditSubmitting extends RemindersCreateEditState {
  const RemindersCreateEditSubmitting({
    super.isNewEntry,
    super.reminder,
  });
}

@immutable
class RemindersCreateEditSuccess extends RemindersCreateEditState {
  const RemindersCreateEditSuccess({
    super.isNewEntry,
    super.reminder,
  });
}

@immutable
class RemindersCreateEditError extends RemindersCreateEditState {
  const RemindersCreateEditError({
    super.isNewEntry,
    super.reminder,
  });
}

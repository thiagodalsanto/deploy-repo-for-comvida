part of 'reminders_actions_cubit.dart';

@immutable
abstract class RemindersActionsState extends Equatable {
  const RemindersActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class RemindersActionsInitial extends RemindersActionsState {}

@immutable
class RemindersActionsLoading extends RemindersActionsState {}

@immutable
class RemindersActionsDeleteSuccess extends RemindersActionsState {}

@immutable
class RemindersActionsError extends RemindersActionsState {}
